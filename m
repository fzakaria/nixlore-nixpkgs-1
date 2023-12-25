From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_apply_patch_to_fix_SplitPCM:_Dev?= =?utf-8?q?ice_argument_may_not_b=E2=80=A6?=
Date: Mon, 25 Dec 2023 12:42:51 +0000
Message-ID: <272991.c1868968728@nixpkgs.nixlore.dev>
In-Reply-To: <272991@nixpkgs.nixlore.dev>
References: <272991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272991#issuecomment-1868968728
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arh78750 Since this is a very simple one-byte patch of a configuration file, I personally just manually edited the file of the broken package in the nix-store by temporarily mounting it rw. In practice you should never ever do that, but in this specific case it's an acceptable workaround because it doesn't affect dependent packages and would otherwise cause too many rebuilds. Just be prepared to redo it when you update your system.
