From: "DinnerBug" <DinnerBug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spyder python3.11.9 can't find spyder_kernels module
Date: Mon, 14 Oct 2024 12:38:46 +0000
Message-ID: <334077.c2411119802@nixpkgs.nixlore.dev>
In-Reply-To: <334077@nixpkgs.nixlore.dev>
References: <334077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334077#issuecomment-2411119802
X-GitHub-Login: DinnerBug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I just learned how to install python package correctly in system-wide.
> 
> ```
> (pkgs.python3.withPackages (python-pkgs: [python-pkgs.spyder]))
> ```

This worked for me, thanks a lot :)
