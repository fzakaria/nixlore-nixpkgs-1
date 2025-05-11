From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Sun, 11 May 2025 12:47:40 +0000
Message-ID: <402789.rc2083515486@nixpkgs.nixlore.dev>
In-Reply-To: <402789.patch.60c420a6078e@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.patch.60c420a6078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2083515486
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-daemon/package.nix b/pkgs/by-name/ho/holo-daemon/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkg-config
> +    protobuf
> +  ];
> +  buildInputs = [
> +    pcre2
> +  ];
> +
> +  # Might not be needed if latest nightly compiler version is used

This can be removed when Rust 1.87 is packaged in nixpkgs. I hit the same issue a few days ago :)
