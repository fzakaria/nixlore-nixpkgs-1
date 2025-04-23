From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Wed, 23 Apr 2025 08:49:18 +0000
Message-ID: <346940.rc2055566805@nixpkgs.nixlore.dev>
In-Reply-To: <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.patch.6c9a6b20b493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2055566805
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/amazon-image.nix b/nixos/tests/amazon-image.nix
> @@ -0,0 +1,60 @@
> +# Tests building and running a GUID Partition Table (GPT) appliance image.

Nothing about this test, except maybe the sectorSize is amazon-specifc, anymore. Its a generic test for repart-built gpt images.
