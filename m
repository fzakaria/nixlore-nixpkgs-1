From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Thu, 04 Jan 2024 10:45:16 +0000
Message-ID: <278412.rc1441598247@nixpkgs.nixlore.dev>
In-Reply-To: <278412.r1803911006@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.r1803911006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1441598247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/brainflow/default.nix b/pkgs/development/libraries/brainflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-8SZDma05imXcCW/NbRjQTkxL9gKSDCQ64yG6E+GhevA=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "BrainFlow is a library intended to obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors.";

```suggestion
    description = "Obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors";
```
