From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Tue, 06 Aug 2024 13:19:13 +0000
Message-ID: <332703.c2271277102@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2271277102
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on `strace`:

```
getcwd("/nix/store/8lf3xv4pgnbccm6zv0yzijg8pmzyk1gd-ventoy-1.0.99/share/ventoy", 4096) = 71                                         
getuid()                                = 1001                    
getppid()                               = 884672                  
getpid()                                = 884675                  
openat(AT_FDCWD, "log.txt", O_RDWR|O_CREAT|O_APPEND, 0666) = -1 EROFS (Read-only file system)
```
