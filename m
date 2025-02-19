From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 19 Feb 2025 19:16:24 +0000
Message-ID: <383450.rc1962239672@nixpkgs.nixlore.dev>
In-Reply-To: <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r1962239672
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = lib.singleton makeWrapper;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "BuildGrid";
> +    repo = "${pname}/${pname}";
> +    rev = "${version}";
> +    sha256 = "sha256-xsMsChMjwkS2y6zmkqt6QU7qUTRtP8/NDK5kLVr+Elo=";

Use `hash` instead of `sha256`
