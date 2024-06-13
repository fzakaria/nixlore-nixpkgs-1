From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinzel: init at 0-unstable-2020-07-22
Date: Thu, 13 Jun 2024 07:21:37 +0000
Message-ID: <318987.rc1637690322@nixpkgs.nixlore.dev>
In-Reply-To: <318987.r2114926784@nixpkgs.nixlore.dev>
References: <318987@nixpkgs.nixlore.dev> <318987.r2114926784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318987#discussion_r1637690322
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinzel/package.nix b/pkgs/by-name/ci/cinzel/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "cinzel";
> +  version = "0-unstable-2020-07-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "NDISCOVER";
> +    repo = "Cinzel";
> +    rev = "dd598495b0fb2ad84270d5cc75d642d2f1e8eabf";
> +    sha256 = "sha256-V3vSxe5eHN0BUplzmmBchzuV+gz36WfgZZezJ6NfaWg=";

```suggestion
    hash = "sha256-V3vSxe5eHN0BUplzmmBchzuV+gz36WfgZZezJ6NfaWg=";
```
