From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 15:52:06 +0000
Message-ID: <336261.rc1790482872@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.87a2986c1ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790482872
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,88 @@
> [...]
> +
> +jobs:
> +  # Check that code owners is valid
> +  check:
> +    name: Check
> +    runs-on: ubuntu-latest
> +    steps:
> +    - uses: cachix/install-nix-action@9f70348d77d0422624097c4b7a75563948901306 # v29

Now v30 https://github.com/NixOS/nixpkgs/pull/347063
