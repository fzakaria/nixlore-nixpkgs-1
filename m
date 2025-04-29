From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 11:09:01 +0000
Message-ID: <402787.rc2066089244@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066089244
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/1.3.nix b/pkgs/development/libraries/webrtc-audio-processing/1.3.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [
> +    abseil-cpp
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (

The legacy darwin SDK should be able to removed safely
