From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Tue, 13 Aug 2024 23:44:27 +0000
Message-ID: <333262.rc1716108132@nixpkgs.nixlore.dev>
In-Reply-To: <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1716108132
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,32 +3,118 @@
> [...]
> +```nix
> +runCommandWith {
> +  name = "example";
> +  derivationArgs.nativeBuildInputs = [ cowsay ];
> +} ''
> +  cowsay > $out <<EOMOO
> +  'runCommandWith' is a bit cumbersome,
> +  so we have more-ergonomic wrappers.

```suggestion
  so we have more ergonomic wrappers.
```
