From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.open-hypergraphs: init at 0.1.2
Date: Thu, 13 Feb 2025 03:26:03 +0000
Message-ID: <380798.rc1953732759@nixpkgs.nixlore.dev>
In-Reply-To: <380798.rc1950141534@nixpkgs.nixlore.dev>
References: <380798@nixpkgs.nixlore.dev> <380798.rc1950141534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380798#discussion_r1953732759
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-hypergraphs/default.nix b/pkgs/development/python-modules/open-hypergraphs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [
> +    "open_hypergraphs"
> +  ];
> +
> +  meta = {
> +    description = "An implementation of open hypergraphs for string diagrams";
> +    homepage = "https://github.com/statusfailed/open-hypergraphs";
> +    changelog = "https://github.com/statusfailed/open-hypergraphs/blob/${src.rev}/CHANGELOG.md";

In the absence of clear contribution guidelines on this I prefer to leave as-is to avoid oscillating back and forth, I think
