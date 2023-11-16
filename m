From: "365tuwe" <365tuwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tera-cli: init at 0.2.5
Date: Thu, 16 Nov 2023 09:38:21 +0000
Message-ID: <267852.rc1395415755@nixpkgs.nixlore.dev>
In-Reply-To: <267852.rc1395393118@nixpkgs.nixlore.dev>
References: <267852@nixpkgs.nixlore.dev> <267852.rc1395393118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267852#discussion_r1395415755
X-GitHub-Login: 365tuwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tera-cli/package.nix b/pkgs/by-name/te/tera-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    hash = "sha256-W+pcVLxOlikwAGvx0twm23GyCMzdqnHY0YBNtcsSB5I=";
> +  };
> +
> +  cargoHash = "sha256-A01mok8KQk1FV8P7E4svdBCW6xqpduHy1XuUcdDFjfc=";
> +
> +  meta = with lib; {
> +    description = "A command line utility written in Rust to render templates from json|toml|yaml && ENV, using the tera templating engine";

This is the project's original description from https://github.com/chevdor/tera-cli/blob/9f845e7ed47efcc434e66098f279da08146bf1e2/Cargo.toml#L3 - is there a reason not to use this?
