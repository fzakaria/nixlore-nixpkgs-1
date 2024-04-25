From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broom: init at 0.3.0
Date: Thu, 25 Apr 2024 03:17:48 +0000
Message-ID: <306057.rc1578798115@nixpkgs.nixlore.dev>
In-Reply-To: <306057.patch.7bacb4ec629b@nixpkgs.nixlore.dev>
References: <306057@nixpkgs.nixlore.dev> <306057.patch.7bacb4ec629b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306057#discussion_r1578798115
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -423,6 +423,12 @@
>      github = "abysssol";
>      githubId = 76763323;
>    };
> +  a-camarillo = {

from the github checks that ran:

 trace: maintainer acairncross (line 432) should be listed after abysssol, not after a-camarillo (line 426)
