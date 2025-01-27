From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Mon, 27 Jan 2025 18:42:46 +0000
Message-ID: <370869.rc1931024222@nixpkgs.nixlore.dev>
In-Reply-To: <370869.rc1930108868@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.rc1930108868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1931024222
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1375,6 +1375,26 @@ This hook only runs when compiling for Linux.
>  
>  This sets `SOURCE_DATE_EPOCH` to the modification time of the most recent file.
>  
> +### `add-bin-to-path.sh` {#add-bin-to-path.sh}
> +
> +This setup hook adds the `./bin/` directory to the `PATH` environment variable,

Thank you, I just updated the documentation. Let me know if this resolves this feedback.
