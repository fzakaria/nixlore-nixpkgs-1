From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Mon, 19 Aug 2024 22:01:23 +0000
Message-ID: <332703.c2297533278@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2297533278
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> based on `strace`:
> 
> ```
> getcwd("/nix/store/8lf3xv4pgnbccm6zv0yzijg8pmzyk1gd-ventoy-1.0.99/share/ventoy", 4096) = 71                                         
> getuid()                                = 1001                    
> getppid()                               = 884672                  
> getpid()                                = 884675                  
> openat(AT_FDCWD, "log.txt", O_RDWR|O_CREAT|O_APPEND, 0666) = -1 EROFS (Read-only file system)
> ```

What does this mean for the likeliness that the GUI will be fixed/added? Is it not possible?
