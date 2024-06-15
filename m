From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Sat, 15 Jun 2024 07:04:59 +0000
Message-ID: <319053.rc1640834644@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1639803590@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1639803590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1640834644
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
> @@ -0,0 +1,158 @@
> +backendId:

How about merging `rapidocr-onnxruntime` for the moment which seems to be in good state, and decide what to do after that? I'm badly looking for that package in `open-webui` actually.
