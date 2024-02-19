From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Mon, 19 Feb 2024 09:37:08 +0000
Message-ID: <289733.rc1494264002@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.693a5c335c0a@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.693a5c335c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1494264002
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
> @@ -36,9 +36,6 @@ buildPythonPackage rec {
>      qtconsole

Could you please remove `imageio` and `napri-plugin-engine`, and add `qtpy`?
https://github.com/napari/napari-console/blob/e2a8d7120a179c26295431a5c40820dcda6bb8f0/setup.cfg#L29-L33
