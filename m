From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ietf-cli: init at v1.27
Date: Mon, 23 Dec 2024 20:52:00 +0000
Message-ID: <367404.rc1896114233@nixpkgs.nixlore.dev>
In-Reply-To: <367404.rc1894994812@nixpkgs.nixlore.dev>
References: <367404@nixpkgs.nixlore.dev> <367404.rc1894994812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367404#discussion_r1896114233
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  name = "ietf-cli";
> +  version = "1.27";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulehoffman";
> +    repo = "ietf-cli";
> +    rev = version;

Ah, sorry, I didn't actually check upstream, I assumed
