From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added colorscad package
Date: Tue, 01 Jul 2025 12:38:20 +0000
Message-ID: <420963.c3023843964@nixpkgs.nixlore.dev>
In-Reply-To: <420963@nixpkgs.nixlore.dev>
References: <420963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420963#issuecomment-3023843964
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your first contribution to nixpkgs! Currently the CI pipeline is failing for two reasons:

1. You added yourself as a maintainer using

    ```nix
    maintainers = with maintainers; ["knoc-off"];
    ```

    This causes an error because it's expected to be a maintainer defined in [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). Instructions on how to add yourself as a maintainer can be found at the beginning of the file and in https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md.

2. The code is not formatted (lists need a space after the opening and before the closing bracket). More about the formatting rules and how to format the code automatically can be found in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting

Additionally, the commit message should be `colorscad: init at 0.7.0` according to the commit conventions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
