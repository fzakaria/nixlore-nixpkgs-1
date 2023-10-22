From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.stem: enable on Python 3.11
Date: Sun, 22 Oct 2023 23:29:24 +0000
Message-ID: <262813.rc1367990099@nixpkgs.nixlore.dev>
In-Reply-To: <262813.patch.96c294e7cacf@nixpkgs.nixlore.dev>
References: <262813@nixpkgs.nixlore.dev> <262813.patch.96c294e7cacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262813#discussion_r1367990099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stem/default.nix b/pkgs/development/python-modules/stem/default.nix
> @@ -1,38 +1,45 @@
> [...]
> +    ${python.interpreter} run_tests.py --unit
> +
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {
> +    changelog = "https://github.com/torproject/stem/blob/${src.rev}/docs/change_log.rst";
>      description = "Controller library that allows applications to interact with Tor";

```suggestion
    description = "Controller library that allows applications to interact with Tor";
    downloadPage = "https://github.com/torproject/stem";
```
