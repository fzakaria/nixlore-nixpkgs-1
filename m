From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 01:42:22 +0000
Message-ID: <398813.rc2048056653@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2048036256@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2048036256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048056653
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
> +    homepage = "https://github.com/geph-official/geph5";
> +    changelog = "https://github.com/geph-official/geph5/releases/tag/geph5-client-v${finalAttrs.version}";
> +    mainProgram = "geph5-client";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.mpl20;

> https://github.com/geph-official/geph5?tab=readme-ov-file#license
> It looks like both licenses are used though, how should I set this field?

It is best to ask the author, since the repo doesn't contain any license file.
