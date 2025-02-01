From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jobspy: init at 1.1.75
Date: Sat, 01 Feb 2025 09:58:03 +0000
Message-ID: <377584.rc1938243089@nixpkgs.nixlore.dev>
In-Reply-To: <377584.patch.dc415bcd5c4e@nixpkgs.nixlore.dev>
References: <377584@nixpkgs.nixlore.dev> <377584.patch.dc415bcd5c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377584#discussion_r1938243089
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jobspy/default.nix b/pkgs/development/python-modules/jobspy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [ "jobspy" ];
> +
> +  # no package tests because they all require networking/polling
> +
> +  meta = {
> +    description = "Jobs scraper library for job sites";
> +    downloadPage = "https://github.com/Bunsly/JobSpy";
> +    homepage = "https://github.com/Bunsly/JobSpy";

```suggestion
    homepage = "https://github.com/Bunsly/JobSpy";
    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${version}";
```
