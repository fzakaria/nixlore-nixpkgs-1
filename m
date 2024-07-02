From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Tue, 02 Jul 2024 08:34:13 +0000
Message-ID: <321237.c2202319944@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2202319944
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was `types.str` chosen for configuration values which are clearly meant to be integers?

Agree on that, but the config file require quotes on numbers: http://snapper.io/manpages/snapper-configs.html
