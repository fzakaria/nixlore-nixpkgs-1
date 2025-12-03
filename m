From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Wed, 03 Dec 2025 12:48:49 +0000
Message-ID: <318777.c3606701745@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-3606701745
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really would like to pin a glib myself, as that probably has issues with newer compilers or breaks something somewhere 
else.

It's not pinning glib, only the collation part of glib (which might still not be what you want and would differ from the current behavior, hence I would propose to add it behind an option to the postgres package). But I don't have time to implement this myself, but thought I leave the idea here, if someone else wants to give it a go.
