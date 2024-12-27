From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 01:15:23 +0000
Message-ID: <368404.rc1898171076@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898171076
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ghostty-org";
> +    repo = "ghostty";
> +    tag = "v${final.version}";
> +    hash = "sha256-AHI1Z4mfgXkNwQA8xYq4tS0/BARbHL7gQUT41vCxQTM=";
> +  };
> +

```suggestion

  strictDeps = true;

```
This is good to have since we're juggling some native and not-so-native versions of dependencies (like glib)
