From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Wed, 29 Nov 2023 23:33:31 +0000
Message-ID: <269686.rc1409990093@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1409990093
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wfview";
> +  version = "1.64";
> +  src = fetchFromGitLab {
> +    owner = "eliggett";
> +    repo = "wfview";
> +    rev = "v${version}";
> +    sha256 = "QdrCji+gktrWfJKf9+yPkmdzfXOMIh4lwG2JA8WVUT8=";

```suggestion
    hash = "sha256-QdrCji+gktrWfJKf9+yPkmdzfXOMIh4lwG2JA8WVUT8=";
```
