From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Sun, 22 Dec 2024 22:11:24 +0000
Message-ID: <367466.rc1895074386@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1895074386
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  perl,
> +  rocksdb,
> +  protobuf,
> +  cmake,
> +  restate,
> +}:
> +let
> +  # Have to link against this fork until this PR is merged

You can put the diff the PR represents into the folder with the `package.nix` and apply it to the source, then pull from the original repo
