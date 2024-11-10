From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testkube: init at 2.1.56
Date: Sun, 10 Nov 2024 02:36:54 +0000
Message-ID: <353751.rc1835564073@nixpkgs.nixlore.dev>
In-Reply-To: <353751.patch.feb8a2753c1f@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev> <353751.patch.feb8a2753c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751#discussion_r1835564073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "testkube";
> +  version = "2.1.56";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubeshop";
> +    repo = "testkube";
> +    rev = "v${version}";
> +    sha256 = "sha256-P+A9lUMzQ3M0SEVZBMDSMj8S0uCsEhadv5vDRxbQORA=";

```suggestion
    hash = "sha256-P+A9lUMzQ3M0SEVZBMDSMj8S0uCsEhadv5vDRxbQORA=";
```
