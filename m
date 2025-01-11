From: "itz-Jana" <itz-Jana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-faster-whisper: remove ProcSubset protection
Date: Sat, 11 Jan 2025 14:45:48 +0000
Message-ID: <372898.rc1912061407@nixpkgs.nixlore.dev>
In-Reply-To: <372898.rc1911964567@nixpkgs.nixlore.dev>
References: <372898@nixpkgs.nixlore.dev> <372898.rc1911964567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372898#discussion_r1912061407
X-GitHub-Login: itz-Jana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -272,8 +272,6 @@ in
>              ProtectKernelModules = true;
>              ProtectKernelTunables = true;
>              ProtectControlGroups = true;
> -            ProtectProc = "invisible";

Oh, I misread that then, I'll give it a try and change it if it works!
