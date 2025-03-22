From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 10:22:52 +0000
Message-ID: <389975.rc2008741279@nixpkgs.nixlore.dev>
In-Reply-To: <389975.patch.118643975975@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.patch.118643975975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008741279
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rseichter";
> +    repo = "stown";
> +    tag = version;
> +    hash = "sha256-iHeqmlo7be28ISJfPZ7GZC2gj2VVgt20ORnfYVToo0A=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = with python3Packages; [
```
