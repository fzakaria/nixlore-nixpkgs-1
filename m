From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-cmd: init at 0.2a0
Date: Wed, 08 Jan 2025 10:53:27 +0000
Message-ID: <359379.rc1906995134@nixpkgs.nixlore.dev>
In-Reply-To: <359379@nixpkgs.nixlore.dev>
References: <359379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359379#discussion_r1906995134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-cmd/package.nix b/pkgs/by-name/ll/llm-cmd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    python3Packages.pytestCheckHook
> +  ];
> +
> +  pythonImportCheck = [
> +    "llm_cmd"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
The `with lib;` pattern is discouraged.
