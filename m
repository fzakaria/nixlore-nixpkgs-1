From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 15:28:02 +0000
Message-ID: <345554.rc1795678029@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795180542@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795180542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795678029
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "onekey-sec";
> +    repo = "unblob";
> +    rev = version;
> +    hash = "sha256-r5UGoCOzYO/v7cAkbhOmeX7caspues/k/gokuzh1wsU=";
> +    forceFetchGit = true;

No:
```
       error: function 'anonymous lambda' called with unexpected argument 'fetchLFS'
       at /nix/store/qhycnc3wyxszflkpkipnzma39zfpg3ih-source/pkgs/build-support/fetchurl/default.nix:52:1:
           51|
           52| {
             | ^
           53|   # URL to fetch.
```
