From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pros-cli: init at 3.5.5
Date: Sat, 05 Apr 2025 15:54:20 +0000
Message-ID: <396371.rc2029903045@nixpkgs.nixlore.dev>
In-Reply-To: <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
References: <396371@nixpkgs.nixlore.dev> <396371.patch.48f96713ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396371#discussion_r2029903045
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pros-cli/package.nix b/pkgs/by-name/pr/pros-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +let
> +  version = "3.5.5";
> +  pname = "pros-cli";
> +in
> +python3Packages.buildPythonPackage {
> +  inherit pname version;
> +  doCheck = false;
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
