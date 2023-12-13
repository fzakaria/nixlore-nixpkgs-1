From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Wed, 13 Dec 2023 12:07:49 +0000
Message-ID: <273717.rc1425263627@nixpkgs.nixlore.dev>
In-Reply-To: <273717.patch.c0268a7b9aef@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev> <273717.patch.c0268a7b9aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#discussion_r1425263627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
> @@ -6,6 +6,8 @@
>  
>    govee-lan = callPackage ./govee-lan {};
>  
> +  waste_collection_schedule = callPackage ./waste_collection_schedule {};

Keep this attrset sorted.
