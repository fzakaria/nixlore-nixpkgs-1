From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 13 May 2025 18:29:24 +0000
Message-ID: <399797.rc2087412270@nixpkgs.nixlore.dev>
In-Reply-To: <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev> <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2087412270
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [ "sunspec2" ];
> +
> +  meta = with lib; {
> +    description = "SunSpec Python library for interfacing with SunSpec devices.";
> +    homepage = "https://github.com/sunspec/pysunspec2";
> +    license = licenses.asl20;
> +    maintainers = [ cheriimoya ];

```suggestion
    maintainers = [ lib.maintainers.cheriimoya ];
```
