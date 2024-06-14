From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Fri, 14 Jun 2024 13:09:36 +0000
Message-ID: <319053.rc1639803590@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1639803590
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
> @@ -0,0 +1,158 @@
> +backendId:

I don't think this is allowed in `nixpkgs`. Maybe it's better to add `backend ? "onnxruntime"` as a regular parameter in the top level arguments.
