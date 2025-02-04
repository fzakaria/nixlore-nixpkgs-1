From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: 0.70.0 -> 1.1.0, matrix-authentication-service: 0.12.0 -> 0.13.0
Date: Tue, 04 Feb 2025 19:45:27 +0000
Message-ID: <374272.rc1941796028@nixpkgs.nixlore.dev>
In-Reply-To: <374272.patch.40000454e070@nixpkgs.nixlore.dev>
References: <374272@nixpkgs.nixlore.dev> <374272.patch.40000454e070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374272#discussion_r1941796028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -260,6 +260,14 @@
> [...]
>  
> +- `open-policy-agent` has has been updated to v1.0.0+. This major release makes
> +  the `rego.v1` syntax the default. This is a breaking change for those using v0
> +  Rego. See the
> +  [upgrade documentation](https://www.openpolicyagent.org/docs/v1.0.1/v0-upgrade/)
> +  for more details. For those unable to upgrade yet, there is a
> +  [v0 compatibility mode](https://www.openpolicyagent.org/docs/v1.0.1/v0-compatibility/)
> +  available too.

```suggestion
- `open-policy-agent` has has been updated to 1.0.0+.
  This major release makes the `rego.v1` syntax the default.
  This is a breaking change for those using v0 Rego.
  See the [upgrade documentation](https://www.openpolicyagent.org/docs/v1.0.1/v0-upgrade/) for more details.
  For those unable to upgrade yet, there is a [v0 compatibility mode](https://www.openpolicyagent.org/docs/v1.0.1/v0-compatibility/)
  available too.
```
