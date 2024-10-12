From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/headscale: don't set deprecated options in config
Date: Sat, 12 Oct 2024 08:24:04 +0000
Message-ID: <347991.c2408455662@nixpkgs.nixlore.dev>
In-Reply-To: <347991@nixpkgs.nixlore.dev>
References: <347991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347991#issuecomment-2408455662
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This fixed my split dns as it was present in `dns` but not `dns_config` and both existed in the generated yaml
