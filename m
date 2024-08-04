From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: init at 0.3.3
Date: Sun, 04 Aug 2024 22:05:44 +0000
Message-ID: <332340.rc1703404126@nixpkgs.nixlore.dev>
In-Reply-To: <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
References: <332340@nixpkgs.nixlore.dev> <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332340#discussion_r1703404126
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "72d3130aa098a9e99dbca264a96e2372a1740204";
> +    hash = "sha256-4l5EWjvueSF4ujNvW867HwVO/YoW3e1WLE7f+qlJ0aE=";
> +  };
> +
> +  cargoHash = "sha256-d0S51K8f7w3tjDJMXinKKpxQKs3jgFFC0fhP/VDrU8I=";
> +
> +  meta = {
> +    description = "A microscopic fetch script in Rust, for NixOS systems";

Packaging guidelines dictate that description cannot start with indefinite articles.
```suggestion
    description = "Microscopic fetch script in Rust, for NixOS systems";
```
