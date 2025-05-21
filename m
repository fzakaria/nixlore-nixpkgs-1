From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp: 1.6.0 -> 1.9.0
Date: Wed, 21 May 2025 02:13:39 +0000
Message-ID: <409172.rc2099163417@nixpkgs.nixlore.dev>
In-Reply-To: <409172.patch.7ec690c87d7d@nixpkgs.nixlore.dev>
References: <409172@nixpkgs.nixlore.dev> <409172.patch.7ec690c87d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409172#discussion_r2099163417
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
> @@ -77,6 +80,7 @@ buildPythonPackage rec {
>      pytest-asyncio
>      pytest-examples
>      pytestCheckHook
> +    requests

👍🏻 Just noting the project's [pyproject.toml](https://github.com/modelcontextprotocol/python-sdk/blob/2ca2de767b316832fdcb96984dd53c5c4c80b3be/pyproject.toml) doesn't explicitly include `requests`, but then they do actually [use it in their tests](https://github.com/modelcontextprotocol/python-sdk/blob/2ca2de767b316832fdcb96984dd53c5c4c80b3be/tests/shared/test_streamable_http.py#L16).
