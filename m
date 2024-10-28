From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Mon, 28 Oct 2024 07:33:08 +0000
Message-ID: <349826.rc1818500336@nixpkgs.nixlore.dev>
In-Reply-To: <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev> <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#discussion_r1818500336
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
> @@ -97,6 +172,9 @@ in
>          }
>        );
>        default = { }; # add default values to config
> +      description = ''
> +        Variables to be used within the suricata rules

Missing dot at end of sentence.

Technically, all the above variable options should also end with a dot.
