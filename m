From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Sun, 24 Nov 2024 18:50:40 +0000
Message-ID: <322262.rc1855512452@nixpkgs.nixlore.dev>
In-Reply-To: <322262.rc1855505369@nixpkgs.nixlore.dev>
References: <322262@nixpkgs.nixlore.dev> <322262.rc1855505369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322262#discussion_r1855512452
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, stdenv

Thank you for the hint, @FliegendeWurst . Adjusted accordingly, also rebased to current master.
