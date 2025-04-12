From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.5.0 -> 2.5.1
Date: Sat, 12 Apr 2025 09:30:35 +0000
Message-ID: <397893.rc2040618447@nixpkgs.nixlore.dev>
In-Reply-To: <397893.rc2040386881@nixpkgs.nixlore.dev>
References: <397893@nixpkgs.nixlore.dev> <397893.rc2040386881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397893#discussion_r2040618447
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -70,6 +70,7 @@ in
>        documentation = [ "https://music-assistant.io" ];
>  
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "dhcpcd.service" ];

done
