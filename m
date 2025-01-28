From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-injection-tester: init at dbcf85f
Date: Tue, 28 Jan 2025 08:29:21 +0000
Message-ID: <377489.rc1931721947@nixpkgs.nixlore.dev>
In-Reply-To: <377489@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489#discussion_r1931721947
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/command-injection-tester/default.nix b/pkgs/applications/misc/command-injection-tester/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication {
```
