From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqualung: init at 2.0
Date: Fri, 23 May 2025 12:03:39 +0000
Message-ID: <410096.rc2104447873@nixpkgs.nixlore.dev>
In-Reply-To: <410096.patch.f4ff3b27f7fc@nixpkgs.nixlore.dev>
References: <410096@nixpkgs.nixlore.dev> <410096.patch.f4ff3b27f7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410096#discussion_r2104447873
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1448,6 +1448,11 @@
>      githubId = 5149377;
>      name = "Amine Chikhaoui";
>    };
> +  amiryal = {
> +    name = "Amir Yalon";
> +    email = "nixpkgs-maintainer@please.nospammail.net";

Maintainer emails are displayed on https://search.nixos.org, so it's important that you can receive emails from this address - if this is a fake email address, FYI email is optional if you have `githubId` set. We just need *some* way to contact you online.
