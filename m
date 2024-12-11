From: "danihek" <danihek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 22:58:02 +0000
Message-ID: <364360.rc1881125049@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1881013352@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1881013352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881125049
X-GitHub-Login: danihek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> +{

@pluiedev sorry for bothering once again, could you point out what I'm doing wrong? 
It can't pass [nixpkgs-vet](https://github.com/NixOS/nixpkgs/actions/runs/12286137129/job/34285655226?pr=364360), 
and also fails here: 
https://github.com/NixOS/nixpkgs/actions/runs/12286137123/job/34285705423?pr=364360#step:5:576
