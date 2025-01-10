From: "oystercafe" <oystercafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Fri, 10 Jan 2025 10:07:25 +0000
Message-ID: <368124.rc1910138201@nixpkgs.nixlore.dev>
In-Reply-To: <368124.rc1909561554@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.rc1909561554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1910138201
X-GitHub-Login: oystercafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "upcloud-cli";
> +    tag = "v${version}";
> +    hash = "sha256-0hXqqLqZLX9zkRk6/sOh3/w+v5piuAV1277Nk6w1i6s=";
> +  };
> +
> +  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";
> +
> +  meta = {

Checked and it works, thanks. HOWEVER, the version in the executable is actually defined at build time, and this pkg builds the executable itself. so I could add this code to check the version but it'd basically only verify the fact that I myself set the version number at build time. Should I still add it?
