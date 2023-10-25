From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubdsrv: init at v1.1-rc1 and enable as dependency of libnbd
Date: Wed, 25 Oct 2023 02:17:02 +0000
Message-ID: <263235.rc1371038604@nixpkgs.nixlore.dev>
In-Reply-To: <263235.r1696195937@nixpkgs.nixlore.dev>
References: <263235@nixpkgs.nixlore.dev> <263235.r1696195937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263235#discussion_r1371038604
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ubdsrv/default.nix b/pkgs/development/libraries/ubdsrv/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Userspace block device driver";
> +    homepage = "https://github.com/ming1/ubdsrv";
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.lx ];

Since it is a dependency of a package I maintain, can you list me as maintainer too?
