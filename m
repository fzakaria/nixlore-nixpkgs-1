From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heliocron: init at 0.8.1
Date: Tue, 03 Sep 2024 09:42:16 +0000
Message-ID: <338936.rc1741758257@nixpkgs.nixlore.dev>
In-Reply-To: <338936.patch.353b8c3ad389@nixpkgs.nixlore.dev>
References: <338936@nixpkgs.nixlore.dev> <338936.patch.353b8c3ad389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338936#discussion_r1741758257
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heliocron/package.nix b/pkgs/by-name/he/heliocron/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-5rzFz29Bpy2GR6bEt2DdCq9RtpdcY3SK/KnZrBrHUvk=";
> +  };
> +
> +  cargoHash = "sha256-RjYE2TBvHnBgiwJi/Ys+wAmJoMHJuimcD07FOqwkcis=";
> +
> +  meta = {
> +    description = "Command line application written in Rust capable of delaying execution of other programs for time periods relative to sunrise and sunset";

is it possible to have shorter description, currently `longDescription` is same length as `description`

we can borrom from arch, `Execute tasks relative to sunset, sunrise and other solar events` ?
