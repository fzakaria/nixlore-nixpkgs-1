From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recon-ng: init at 5.1.2
Date: Tue, 17 Dec 2024 03:08:39 +0000
Message-ID: <365416.rc1887835500@nixpkgs.nixlore.dev>
In-Reply-To: <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
References: <365416@nixpkgs.nixlore.dev> <365416.patch.e48f0a6eb584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365416#discussion_r1887835500
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recon-ng/package.nix b/pkgs/by-name/re/recon-ng/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lanmaster53";
> +    repo = "recon-ng";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-W7pL4Rl86i881V53SAwECAMp2Qj/azPM3mdvxvt+gjc=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
