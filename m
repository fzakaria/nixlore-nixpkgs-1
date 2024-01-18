From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioccheck: fix build
Date: Thu, 18 Jan 2024 11:23:24 +0000
Message-ID: <281457.r1829458593@nixpkgs.nixlore.dev>
In-Reply-To: <281457@nixpkgs.nixlore.dev>
References: <281457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281457#pullrequestreview-1829458593
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/281457#issuecomment-1898292781)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-281457]$ ./results/ioccheck/bin/ioccheck 
                                                                          
_|                                _|                            _|        
      _|_|      _|_|_|    _|_|_|  _|_|_|      _|_|      _|_|_|  _|  _|    
_|  _|    _|  _|        _|        _|    _|  _|_|_|_|  _|        _|_|      
_|  _|    _|  _|        _|        _|    _|  _|        _|        _|  _|    
_|    _|_|      _|_|_|    _|_|_|  _|    _|    _|_|_|    _|_|_|  _|    _|  
                                                                          
                                                                          

v0.4.0 (https://github.com/ranguli/ioccheck)

Usage: ioccheck [OPTIONS] IOC
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
