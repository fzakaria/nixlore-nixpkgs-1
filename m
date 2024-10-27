From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symcc: init at 1.0-unstable-2024-07-16
Date: Sun, 27 Oct 2024 14:57:15 +0000
Message-ID: <351654.rc1818118512@nixpkgs.nixlore.dev>
In-Reply-To: <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev> <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654#discussion_r1818118512
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "symcc";
> +  version = "1.0-unstable-2024-07-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "eurecom-s3";
> +    repo = "symcc";
> +    rev = "65a3633992318ded8939629eda54022932fd582d";
> +    sha256 = "sha256-WzZLeq+if7FyQKkSMDiqxnjtbb7eg8EVuNkCwxyEryM=";

```suggestion
    hash = "sha256-WzZLeq+if7FyQKkSMDiqxnjtbb7eg8EVuNkCwxyEryM=";
```
