From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gruvbox-plus-icons: init at unstable-2023-11-30"
Date: Fri, 01 Dec 2023 16:49:51 +0000
Message-ID: <271455.c1836450390@nixpkgs.nixlore.dev>
In-Reply-To: <271455@nixpkgs.nixlore.dev>
References: <271455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271455#issuecomment-1836450390
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #266188 has nasty propagatedBuildInputs and a larger closure?
> 
> And the commits aren't properly split...

And the installation logic is flawed, copying everything instead of the icons and doing nested directories of the same name
