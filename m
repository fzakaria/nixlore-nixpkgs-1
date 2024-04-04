From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 04 Apr 2024 06:11:47 +0000
Message-ID: <299618.rc1550984622@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.1557b3394dca@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.1557b3394dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1550984622
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/dub-lock.json b/pkgs/development/tools/literate-programming/Literate/dub-lock.json
> @@ -0,0 +1,3 @@
> +{
> +  "dependencies": {}
> +}

This could be inlined or even just be the default of buildDubPackage.
