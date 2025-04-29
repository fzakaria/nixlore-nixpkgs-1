From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 11:10:43 +0000
Message-ID: <402787.rc2066092814@nixpkgs.nixlore.dev>
In-Reply-To: <402787.patch.6dbbfbe04a01@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.patch.6dbbfbe04a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066092814
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11292,7 +11292,10 @@ with pkgs;
>      gtk3 = gtk4;
>    };
>  
> -  webrtc-audio-processing_1 = callPackage ../development/libraries/webrtc-audio-processing { };
> +  webrtc-audio-processing_2 = callPackage ../development/libraries/webrtc-audio-processing { };

Add new package in the `all-packages` is [discouraged](https://github.com/NixOS/nixpkgs/actions/runs/14728911236/job/41338200154?pr=402787). Please move to `by-name`.
