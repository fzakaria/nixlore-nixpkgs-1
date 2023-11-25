From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Sat, 25 Nov 2023 17:55:22 +0000
Message-ID: <269686.rc1405187503@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1405187503
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, lib, fetchFromGitLab, qcustomplot, qt5, libopus, eigen, portaudio
> +, rtaudio, hidapi, udev, pulseaudio }:
> +stdenv.mkDerivation {
> +  name = "wfview";

```suggestion
  pname = "wfview";
```
`version` is missed.
