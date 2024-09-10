From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Tue, 10 Sep 2024 21:43:07 +0000
Message-ID: <341095.rc1752762954@nixpkgs.nixlore.dev>
In-Reply-To: <341095.rc1752744522@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.rc1752744522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1752762954
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  fileList ? [ ],
> +  fileListRegex ? false,
> +  debug ? false,
> +  hash ? lib.fakeHash,
> +}:
> +
> +runCommand name
> +  {

What does this accomplish?

EDIT: Figured it out. See https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1752775768
