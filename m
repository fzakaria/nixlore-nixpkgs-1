From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 15:42:30 +0000
Message-ID: <392817.rc2016975277@nixpkgs.nixlore.dev>
In-Reply-To: <392817.patch.2da806bb5025@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.patch.2da806bb5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2016975277
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bitbox-bridge.nix b/nixos/tests/bitbox-bridge.nix
> @@ -0,0 +1,26 @@
> +import ./make-test-python.nix (

Use runTest instead (https://github.com/NixOS/nixpkgs/issues/386873), you can check examples on that issue.
