From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Allow user to supply their bootstrapFiles set of tools
Date: Thu, 29 Aug 2024 12:51:21 +0000
Message-ID: <317119.r2268643030@nixpkgs.nixlore.dev>
In-Reply-To: <317119@nixpkgs.nixlore.dev>
References: <317119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317119#pullrequestreview-2268643030
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The two changes to the stdenv look correct for an undeclared `config` option.

Could you please add the appropriate changes to `pkgs/top-level/config.nix` so that it's documented?
