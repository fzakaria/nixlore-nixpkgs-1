From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahrplan: init at 1.1.2
Date: Sun, 20 Oct 2024 03:21:41 +0000
Message-ID: <349904.rc1807594894@nixpkgs.nixlore.dev>
In-Reply-To: <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
References: <349904@nixpkgs.nixlore.dev> <349904.patch.8a82b78f5872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349904#discussion_r1807594894
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-2QVaA2zqqFuxjkKbDXo+SNzkrDCxXiSYMUOftQ++wO4=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ dateutil requests texttable ];
> +
> +  meta = with lib; rec {
> +    description =
> +      "Command line access to the SBB/CFF/FFS timetable from with human readable argument parsing";

```suggestion
      "Command line access to the SBB/CFF/FFS timetable with human readable argument parsing";
```
or anything else that's grammatically correct
