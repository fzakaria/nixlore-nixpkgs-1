From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Fri, 24 Nov 2023 20:12:20 +0000
Message-ID: <268840.rc1404626811@nixpkgs.nixlore.dev>
In-Reply-To: <268840.rc1403150049@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev> <268840.rc1403150049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#discussion_r1404626811
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  nativeCheckInputs = wrapperDeps ++ [
> +    ps.pytestCheckHook
> +    ps.pytest-qt
> +    ps.pytest-xvfb
> +    ps.toml
> +    ps.types-toml
> +    ps.typing-extensions

Removed, it did not affect the tests. Thanks
