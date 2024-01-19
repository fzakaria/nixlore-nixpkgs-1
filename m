From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Fri, 19 Jan 2024 23:25:21 +0000
Message-ID: <276547.rc1459988538@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1459988538
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +      credentialsFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/run/secrets/pyload-credentials.env";
> +        description = ''
> +          File containing PYLOAD_DEFAULT_USERNAME and PYLOAD_DEFAULT_PASSWORD
> +          in the format of an EnvironmentFile=, as described by systemd.exec(5).

```suggestion
          File containing {env}`PYLOAD_DEFAULT_USERNAME` and {env}`PYLOAD_DEFAULT_PASSWORD`
          in the format of an `EnvironmentFile=`, as described by {manpage}`systemd.exec(5)`.
```
