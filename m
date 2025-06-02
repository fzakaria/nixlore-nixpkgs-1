From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Mon, 02 Jun 2025 17:46:58 +0000
Message-ID: <411530.rc2121800167@nixpkgs.nixlore.dev>
In-Reply-To: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2121800167
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/encrypted-dns-server.nix b/nixos/tests/encrypted-dns-server.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    nodes = {
> +      # encrypted dns server
> +      server = {
> +        services.encrypted-dns-server = {
> +          enable = true;
> +          settings = {
> +            state_file = "/var/lib/encrypted-dns-server/encrypted-dns.state";

Should work without this option with correct `WorkingDirectory`
```suggestion
```
