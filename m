From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addr-book-combine: init at 0-unstable-2022-12-14
Date: Mon, 17 Mar 2025 12:07:23 +0000
Message-ID: <364890.rc1998591110@nixpkgs.nixlore.dev>
In-Reply-To: <364890.patch.f5125251a726@nixpkgs.nixlore.dev>
References: <364890@nixpkgs.nixlore.dev> <364890.patch.f5125251a726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364890#discussion_r1998591110
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/addr-book-combine/package.nix b/pkgs/by-name/ad/addr-book-combine/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Combine multiple aerc-style address books into a single address book";
> +    homepage = "https://jasoncarloscox.com/creations/addr-book-combine/";

```suggestion
    homepage = "https://jasoncarloscox.com/creations/addr-book-combine/";
    downloadPage = "https://git.sr.ht/~jcc/addr-book-combine";
```
