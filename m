From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Wed, 02 Apr 2025 06:53:06 +0000
Message-ID: <392938.c2771504604@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#issuecomment-2771504604
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it should just `warnOnInstantiate` then? It will fail eval in nixpkgs, as warnings normally do, and we don't have to do the allowAliases dance everywhere.
