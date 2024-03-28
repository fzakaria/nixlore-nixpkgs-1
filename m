From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Thu, 28 Mar 2024 20:24:42 +0000
Message-ID: <296718.rc1543606316@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540189810@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540189810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1543606316
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +          logging = {
> +            min_level = "info";
> +            writers = singleton {
> +              type = "stdout";
> +              format = "pretty-colored";
> +              time_format = " ";
> +            };
> +          };

Encryption is now default, required, the verification levels and delete keys are configured according to mautrix documentation for additional security
