From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser-quantum: init at 0.7.9-beta
Date: Fri, 08 Aug 2025 22:38:46 +0000
Message-ID: <418395.rc2264088876@nixpkgs.nixlore.dev>
In-Reply-To: <418395.patch.48599d00ee12@nixpkgs.nixlore.dev>
References: <418395@nixpkgs.nixlore.dev> <418395.patch.48599d00ee12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418395#discussion_r2264088876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +let
> +  version = "0.7.9-beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "gtsteffaniak";
> +    repo = "filebrowser";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
for a tag use tag
