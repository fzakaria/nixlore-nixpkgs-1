From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Tue, 11 Mar 2025 23:28:50 +0000
Message-ID: <389115.rc1990286532@nixpkgs.nixlore.dev>
In-Reply-To: <389115.patch.81c4342563fe@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev> <389115.patch.81c4342563fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#discussion_r1990286532
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smp/default.nix b/pkgs/development/python-modules/smp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "smp"
> +  ];
> +
> +  meta = {
> +    description = "Simple Management Protocol (SMP) for remotely managing MCU firmware";
> +    homepage = "https://github.com/JPHutchins/smp";

```suggestion
    homepage = "https://github.com/JPHutchins/smp";
    changelog = "https://github.com/JPHutchins/smp/releases/tag/${version}";
```
