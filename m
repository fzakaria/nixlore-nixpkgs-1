From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: fix settings type
Date: Tue, 21 May 2024 19:19:50 +0000
Message-ID: <312757.c2123289211@nixpkgs.nixlore.dev>
In-Reply-To: <312757@nixpkgs.nixlore.dev>
References: <312757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312757#issuecomment-2123289211
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the nixos test, because settings is now required but unset by default.
