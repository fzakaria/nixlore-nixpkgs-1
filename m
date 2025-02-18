From: "dcasier" <dcasier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Tue, 18 Feb 2025 12:34:28 +0000
Message-ID: <377801.c2665585292@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2665585292
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. I would keep the existing options because they're convenient, even if they can be mapped 1:1 to YAML settings (I didn't remove them when implementing RFC 042 with the INI settings).

you would return all the old options, even if they could be declared in 2 ways?

What added value do you see in returning the old options?
