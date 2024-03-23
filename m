From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: Support derivations in escapeSystemdExecArg
Date: Sat, 23 Mar 2024 15:17:24 +0000
Message-ID: <298380.c2016522443@nixpkgs.nixlore.dev>
In-Reply-To: <298380@nixpkgs.nixlore.dev>
References: <298380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298380#issuecomment-2016522443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested e.g. on the kea-exporter, where I noticed a nixos test went missing. Therefore cleaning that up in here.
