From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 02:15:51 +0000
Message-ID: <393359.c2764936750@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2764936750
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Apptainer and Sylabs SingularityCE (`apptainer` and `singularity`), I would like to add deprecation warning to `<pkg>.override`-based workarounds of `buildGoModule`'s `vendorHash` overriding  in favor of `<pkg>.overrideAttrs { vendorHash = "..."; }`. ~Such deprecation has already been documented in the NixOS 24.11 Release Note.~ (No, it hasn't. I'll add a release note in this PR.)

I'll be able to remove the workaround completely in Nixpkgs 25.11 if the warning can be merged in Nixpkgs 25.05.

- #352756
