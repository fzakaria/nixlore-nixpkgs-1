From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: check if ownership of datadir and config is correct
Date: Tue, 01 Apr 2025 19:25:36 +0000
Message-ID: <379581.c2770475620@nixpkgs.nixlore.dev>
In-Reply-To: <379581@nixpkgs.nixlore.dev>
References: <379581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379581#issuecomment-2770475620
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I'm thinking of this... maybe it's sufficient to check the config directory and let Nextcloud handle the case where data is not readable? 🤔

I think so, since that is the only part handled by tmpfiles, right?
