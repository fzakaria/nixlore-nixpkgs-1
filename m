From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Mon, 18 Dec 2023 09:38:20 +0000
Message-ID: <272501.rc1429792207@nixpkgs.nixlore.dev>
In-Reply-To: <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.patch.65544c693b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1429792207
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,92 @@
> [...]
> +        UDP (21116)
> +      '';
> +    };
> +
> +    relayIP = mkOption {
> +      type = str;
> +      description = ''
> +        The public facing IP of the RustDesk relay

Option descriptions should end with a dot.
