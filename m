From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.5.0 -> 2.5.1
Date: Fri, 11 Apr 2025 22:54:15 +0000
Message-ID: <397893.rc2040386881@nixpkgs.nixlore.dev>
In-Reply-To: <397893.patch.df816b0243f4@nixpkgs.nixlore.dev>
References: <397893@nixpkgs.nixlore.dev> <397893.patch.df816b0243f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397893#discussion_r2040386881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -70,6 +70,7 @@ in
>        documentation = [ "https://music-assistant.io" ];
>  
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "dhcpcd.service" ];

wants/after network-online.target instead please
