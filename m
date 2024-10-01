From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 01 Oct 2024 22:08:55 +0000
Message-ID: <344300.c2387162322@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2387162322
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mhdask please share some info such as which version you're migrating from.
> 
> Also please just try again (wipe and everything), perhaps you just accidentally did something differently.

I am migrating from 1.115.0 to 1.116.2
I have tried making a new dump, and tried deleting everything within /var/lib/postgres, so there should not exist anything before importing the dump

If i do a `SELECT * FROM migrations` in the “old” database, a lot of lines come up
