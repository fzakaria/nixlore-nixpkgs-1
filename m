From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yudit: init at 3.1.0
Date: Tue, 24 Sep 2024 12:58:28 +0000
Message-ID: <344189.rc1773296736@nixpkgs.nixlore.dev>
In-Reply-To: <344189.patch.e7baca71a74e@nixpkgs.nixlore.dev>
References: <344189@nixpkgs.nixlore.dev> <344189.patch.e7baca71a74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344189#discussion_r1773296736
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yudit/package.nix b/pkgs/by-name/yu/yudit/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [
> +    xorg.libX11
> +  ];
> +
> +  meta = {
> +    description = "a free Unicode plain-text editor for Unix-like systems";
> +    homepage = "https://www.yudit.org/";

```suggestion
    homepage = "https://www.yudit.org/";
    changelog = "https://www.yudit.org/download/CHANGELOG.TXT";
    mainProgram = "yudit";
```
