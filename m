From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Wed, 13 Mar 2024 14:50:39 +0000
Message-ID: <289190.c1994579009@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-1994579009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build "(python313.override { enableGil = false; })"

:crossed_fingers:
