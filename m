From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Wed, 29 Jan 2025 23:44:59 +0000
Message-ID: <377842.rc1934815865@nixpkgs.nixlore.dev>
In-Reply-To: <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1934815865
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ openssl libgit2 ];
> +
> +  meta = with lib; {
> +    description = "A CLI tool for ghbountybot";
> +    homepage = "https://github.com/ghbountybot/cli";
> +    license = [ licenses.mit ];
> +    maintainers = with maintainers; [ andrewgazelka ]; # add yourself!

Remove the comment :wink:
