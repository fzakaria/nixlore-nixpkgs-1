From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-shell-theme: init at 46.2.3
Date: Tue, 01 Oct 2024 20:20:16 +0000
Message-ID: <345689.rc1783484530@nixpkgs.nixlore.dev>
In-Reply-To: <345689.patch.edab40d27f5a@nixpkgs.nixlore.dev>
References: <345689@nixpkgs.nixlore.dev> <345689.patch.edab40d27f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345689#discussion_r1783484530
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marble-shell-theme/package.nix b/pkgs/by-name/ma/marble-shell-theme/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "imarkoff";
> +    repo = "Marble-shell-theme";
> +    rev = "5971b15d8115c60c3a16b1d219ecffd2cfcdb323";
> +    hash = "sha256-TX6BSS29EAi2PjL1fMvEKD12RjB9xrfqPSQsJJrUcJg=";
> +  };
> +
> +  buildInputs = [ python3 ];

```suggestion
  nativeBuildInputs = [ python3 ];
```
