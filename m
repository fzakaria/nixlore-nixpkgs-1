From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1fps: init at 0.1.10
Date: Sun, 08 Sep 2024 02:58:17 +0000
Message-ID: <333281.rc1749049628@nixpkgs.nixlore.dev>
In-Reply-To: <333281.patch.68457546c32a@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev> <333281.patch.68457546c32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281#discussion_r1749049628
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -547,6 +547,13 @@ lib.mapAttrs mkLicense ({
>      redistributable = true;
>    };
>  
> +  fsl11Asl20 = {
> +    fullName = "Functional Source License, Version 1.1, Apache 2.0 Future License";
> +    url = "Functional Source License, Version 1.1, MIT Future License";

url??
