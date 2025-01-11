From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffizer: init at 2.13.1
Date: Sat, 11 Jan 2025 22:09:56 +0000
Message-ID: <370378.rc1912257708@nixpkgs.nixlore.dev>
In-Reply-To: <370378.patch.377ca5c199d2@nixpkgs.nixlore.dev>
References: <370378@nixpkgs.nixlore.dev> <370378.patch.377ca5c199d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370378#discussion_r1912257708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffizer/package.nix b/pkgs/by-name/ff/ffizer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  checkFlags = [
> +    # requires internet access
> +    "--skip=run_test_samples_tests_data_template_2"
> +  ];
> +
> +  meta = {
> +    description = "Ffizer is a files and folders initializer / generator. Create any kind (or part) of project from template";

```suggestion
    description = "Files and folders initializer / generator based on templates";
```
description is one sentence fragment following the pattern "$pname is a/an $description".
