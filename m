From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Mon, 23 Jun 2025 08:15:32 +0000
Message-ID: <418977.rc2160997367@nixpkgs.nixlore.dev>
In-Reply-To: <418977.patch.48742217e289@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev> <418977.patch.48742217e289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977#discussion_r2160997367
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # To keep "pname" and "package attribute name" identical, the owners name (kardolus) gets prefixed as identifier.
> +  pname = "kardolus-chatgpt-cli";
> +  version = "1.8.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "kardolus";
> +    repo = "chatgpt-cli";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
