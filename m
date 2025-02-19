From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Wed, 19 Feb 2025 07:30:39 +0000
Message-ID: <377801.c2667737204@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2667737204
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need an `mkChangedOptionModule` for `pdns-recursor.settings` as well, since the format is not backward compatible.
I would link https://docs.powerdns.com/recursor/appendices/yamlconversion.html for the conversion.
