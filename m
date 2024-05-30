From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: init at 0-unstable-2024-05-29
Date: Thu, 30 May 2024 21:46:03 +0000
Message-ID: <315575.rc1621459934@nixpkgs.nixlore.dev>
In-Reply-To: <315575.rc1621447818@nixpkgs.nixlore.dev>
References: <315575@nixpkgs.nixlore.dev> <315575.rc1621447818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315575#discussion_r1621459934
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0-unstable-2024-05-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "itsjunetime";
> +    repo = "tdf";
> +    fetchSubmodules = true;
> +    rev = "51b49b01115d9e25c597c3c29768bf1069a6c6b2";
> +    hash = "sha256-CWnB1e/EWHqSqiOpK2SjlbAry5GHwPlZNP9RQkLA4zQ=";

Done!
