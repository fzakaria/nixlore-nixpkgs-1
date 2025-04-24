From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drip: unbreak, modernize
Date: Thu, 24 Apr 2025 11:59:38 +0000
Message-ID: <394431.rc2058215952@nixpkgs.nixlore.dev>
In-Reply-To: <394431.patch.97607ae705d5@nixpkgs.nixlore.dev>
References: <394431@nixpkgs.nixlore.dev> <394431.patch.97607ae705d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394431#discussion_r2058215952
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drip/package.nix b/pkgs/by-name/dr/drip/package.nix
> @@ -5,23 +5,27 @@
> [...]
>    version = "0.2.4";
>  
>    src = fetchFromGitHub {
>      repo = "drip";
>      owner = "ninjudd";
> -    rev = version;
> +    tag = finalAttrs.version;
>      sha256 = "1zl62wdwfak6z725asq5lcqb506la1aavj7ag78lvp155wyh8aq1";

```suggestion
    hash = "sha256-ASsEPS8l3E3ReerIrVRQ1ICyMKMFa1XE+WYqxxsXhv4=";
```
