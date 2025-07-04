From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpth: init at 3.4.3
Date: Fri, 04 Jul 2025 04:40:45 +0000
Message-ID: <414078.rc2184348114@nixpkgs.nixlore.dev>
In-Reply-To: <414078.patch.2019406ea476@nixpkgs.nixlore.dev>
References: <414078@nixpkgs.nixlore.dev> <414078.patch.2019406ea476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414078#discussion_r2184348114
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpth/package.nix b/pkgs/by-name/gp/gpth/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  meta = {
> +    description = "Organizes and cleans up photos retrieved through Google Takeout";
> +    homepage = "https://github.com/TheLastGimbus/GooglePhotosTakeoutHelper";
> +    changelog = "https://github.com/TheLastGimbus/GooglePhotosTakeoutHelper/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/TheLastGimbus/GooglePhotosTakeoutHelper/blob/v${version}/CHANGELOG.md";
```
