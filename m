From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serles-acme: init at 1.1.0
Date: Mon, 29 Jan 2024 14:26:35 +0000
Message-ID: <283736.c1914803264@nixpkgs.nixlore.dev>
In-Reply-To: <283736@nixpkgs.nixlore.dev>
References: <283736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283736#issuecomment-1914803264
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283736` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python311Packages.serles-acme
- python311Packages.serles-acme.dist
- serles-acme
```
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled  
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled   
error: builder for '/nix/store/fx8zjnkpl9fdsyssj35pqzba0bbfksq8-python3.11-serles-acme-1.1.0.drv' failed with exit code 1;                                                                                                                    
       last 10 log lines:                                                                                              
       >   ir_d = dist.fetch_build_eggs(dist.install_requires)                                                         
       > WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip w
ith sudo, you should use sudo's -H flag.                                                                               
       > WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0xfffff50357d0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/gunicorn/                              
       > WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0xfffff50363d0>: Failed to establis
h a new connection: [Errno -3] Temporary failure in name resolution')': /simple/gunicorn/                   
       > WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0xfffff5036fd0>: Failed to establis
h a new connection: [Errno -3] Temporary failure in name resolution')': /simple/gunicorn/                              
       > WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0xfffff5037c10>: Failed to establis
h a new connection: [Errno -3] Temporary failure in name resolution')': /simple/gunicorn/                              
       > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0xfffff503c810>: Failed to establis
h a new connection: [Errno -3] Temporary failure in name resolution')': /simple/gunicorn/                                                                                                                                                            > ERROR: Could not find a version that satisfies the requirement gunicorn (from versions: none)                                                                                                                                               > ERROR: No matching distribution found for gunicorn
       > error: Command '['/nix/store/dz8lm4h0ivibad5kfc0ya3p3zqyd2fyf-python3-3.11.7/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpzdmv5upi', '--quiet', 'gunicorn']' returned non-zero
 exit status 1.                                                                                                        
       For full logs, run 'nix-store -l /nix/store/fx8zjnkpl9fdsyssj35pqzba0bbfksq8-python3.11-serles-acme-1.1.0.drv'. 
error: 1 dependencies of derivation '/nix/store/ibssracxfwy58k5hm474ss4ia2abdhjb-serles-acme-1.1.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pdkbh4ha34i5km2my52h4gy4f5s3rvxg-review-shell.drv' failed to build
```
