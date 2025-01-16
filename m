From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 16 Jan 2025 08:25:37 +0000
Message-ID: <366194.rc1917941030@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1917939152@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1917939152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1917941030
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nik4.nix b/nixos/tests/nik4.nix
> @@ -0,0 +1,69 @@
> +# This test downloads some example OpenStreetMap data, imports it into a database and then renders a portion of it. The resulting PNG image will be in the output.

But big kudos for writing some tests!
