From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Wed, 24 Jul 2024 16:50:02 +0000
Message-ID: <329482.rc1690139859@nixpkgs.nixlore.dev>
In-Reply-To: <329482.r2197283793@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev> <329482.r2197283793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#discussion_r1690139859
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/Cargo.lock b/pkgs/by-name/ko/komac/Cargo.lock
> @@ -0,0 +1,6033 @@
> [...]
> +version = "1.0.1"
> +source = "registry+https://github.com/rust-lang/crates.io-index"
> +checksum = "7234f0d811589db492d16893e3f21e8e2fd282e6d01b0cddee310322062cc200"
> +dependencies = [
> + "proc-macro2",
> + "quote",
> + "syn 1.0.109",
> +]

I have checked this file is same as upstream ✅ 

```console
> curl -L https://raw.githubusercontent.com/russellbanks/Komac/v2.3.0/Cargo.lock --silent | sha256sum
ed41420aa7f74e656321e0e4bb52bfc245f841a30b46a904df769e13bc7243cc  -

> curl -L https://raw.githubusercontent.com/HeitorAugustoLN/nixpkgs/komac-2.3.0/pkgs/by-name/ko/komac/Cargo.lock --silent | sha256sum
ed41420aa7f74e656321e0e4bb52bfc245f841a30b46a904df769e13bc7243cc  -
```

I couldn't find any pattern that refers fetched Cargo.lock (I don't know why we need to copy the file)
