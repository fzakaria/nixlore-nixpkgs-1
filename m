From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Fri, 20 Oct 2023 07:49:56 +0000
Message-ID: <261378.rc1366604955@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1365840239@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1365840239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1366604955
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,84 @@
> [...]
> +       };
> +       default = {};
> +       description = "Settings for auto-epp application";
> +     };
> +
> +   };
> +
> +  };

While there are linters, I don't think this comment is a requirement for the most part. I know some people use [`nixpkgs-fmt`](https://nix-community.github.io/nixpkgs-fmt/)
