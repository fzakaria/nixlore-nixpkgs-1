From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Mon, 07 Oct 2024 18:24:54 +0000
Message-ID: <332341.rc1790687673@nixpkgs.nixlore.dev>
In-Reply-To: <332341.rc1790626276@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.rc1790626276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790687673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # > -- [3]
> +  #
> +  # To avoid bloating the repository archive size, the UI bundle is not stored
> +  # in Nixpkgs.
> +  #
> +  # For reference, the UI bundle from [3] is 300K large.
> +  #
> +  # [3]: https://gitlab.com/trueNAHO/antora-ui-default/-/commit/83bf9bf5f22a6dee397f8b089eb0315c14a278b5

I'm fine with either, though I did mean the first example **and** I misspoke about the exact field, intending `owner` not `repo` 😳 

I meant this since the rest of the fields (hash, repo, rev) follow as a natural consequence of picking the owner.

But landing it on top of the src is fine with me.
