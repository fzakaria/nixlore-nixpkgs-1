From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] play: init at 0.3.5
Date: Tue, 28 Jan 2025 08:13:38 +0000
Message-ID: <377500.rc1931701878@nixpkgs.nixlore.dev>
In-Reply-To: <377500.patch.d9e7fc09f3a8@nixpkgs.nixlore.dev>
References: <377500@nixpkgs.nixlore.dev> <377500.patch.d9e7fc09f3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377500#discussion_r1931701878
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/play/package.nix b/pkgs/by-name/pl/play/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "play";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "paololazzari";
> +    repo = "play";
> +    tag = "v${version}";
> +    sha256 = "sha256-31naTjYwCytytKXg9tQo2qx0hVoBwBwL7nVeoAV+/go=";

```suggestion
    hash = "sha256-31naTjYwCytytKXg9tQo2qx0hVoBwBwL7nVeoAV+/go=";
```
