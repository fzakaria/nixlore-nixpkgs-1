From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awsume is missing 'setuptools' dependency
Date: Fri, 13 Dec 2024 17:52:42 +0000
Message-ID: <364969.c2541964866@nixpkgs.nixlore.dev>
In-Reply-To: <364969@nixpkgs.nixlore.dev>
References: <364969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364969#issuecomment-2541964866
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, you can also do eg.
```
programs.zsh.shellAliases.awsume = ". ${lib.getExe pkgs.awsume}";
```
