From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VoiceOfFaust: 1.1.4 -> 1.1.5
Date: Sun, 19 Nov 2023 21:01:47 +0000
Message-ID: <267970.rc1398493775@nixpkgs.nixlore.dev>
In-Reply-To: <267970.patch.4cdaa373b3b4@nixpkgs.nixlore.dev>
References: <267970@nixpkgs.nixlore.dev> <267970.patch.4cdaa373b3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267970#discussion_r1398493775
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
> @@ -16,35 +16,20 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ faust2jack faust2lv2 ];
>  
> -  runtimeInputs = [ pitchTracker ];
> +  runtimeInputs = [ pitchTracker jack-example-tools ];

Is this even necessary, as you seem to hardcode the paths already?
