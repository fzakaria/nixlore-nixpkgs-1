From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Mon, 23 Oct 2023 17:03:37 +0000
Message-ID: <262915.rc1368993306@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1368993306
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -0,0 +1,126 @@
> [...]
> +  options.services.certspotter = {
> +    enable = lib.mkEnableOption "Cert Spotter, a Certificate Transparency log monitor";
> +
> +    sendmailPath = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        Path to the `sendmail` binary. By default, the local sendmail wrapper is used
> +        (see `config.services.mail.sendmailSetuidWrapper`).

```suggestion
        (see {option}`services.mail.sendmailSetuidWrapper`).
```
