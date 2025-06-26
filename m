From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: drop
Date: Thu, 26 Jun 2025 00:33:00 +0000
Message-ID: <419916.c3006613785@nixpkgs.nixlore.dev>
In-Reply-To: <419916@nixpkgs.nixlore.dev>
References: <419916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419916#issuecomment-3006613785
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that does lay it out pretty clearly. Particularly this following sentence:

> With that in mind, be aware that displaying arbitrary content from untrusted sources poses a severe security risk that Electron is not intended to handle.

To be clear, there *are* a lot of isolation mechanisms at play, but it seems that they're considered by electron as "extra lines of defense" against compromise of the remote source or the connection, rather than acceptable defenses for viewing arbitrary web sites.
