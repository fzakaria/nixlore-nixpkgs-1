From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Wed, 10 Dec 2025 16:27:54 +0000
Message-ID: <403310.rc2607361952@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274898866@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274898866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2607361952
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      CoreCommand = "";
> +      GUIEnabled = 0;
> +      GUICommand = "";
> +    };
> +    HTTPDownload = {
> +      URL_1 = "";
> +    };
> +  };

Perfectly legit question, honestly I don't know but I didn't feel confident enough to say that not having everything would make it work the same, the way I use `amule` is quite simple and I don't use all the features.
IIRC what I've put here is simply what `amule` autogenerates when you first start it.
