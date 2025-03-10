From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 10 Mar 2025 10:23:03 +0000
Message-ID: <388656.rc1987003792@nixpkgs.nixlore.dev>
In-Reply-To: <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r1987003792
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "derivation";
> +    hash = "sha256-/nUvV0tgPzOJ5L+EXw6J/1lgRT+BPnlkv7yzko15o6A";
> +  };
> +
> +  cargoHash = "sha256-5kDWFJ6kmzrs5U1uOfmGTLE+z8DGcS+BIv8ZIUU4StA=";
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/systemd/user

```suggestion
```
install `-D` already create the directories for you
