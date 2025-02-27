From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:25:51 +0000
Message-ID: <344300.r2647589416@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#pullrequestreview-2647589416
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This guide did not work for my docker-compose based setup and needs to be changed accordingly.

Additionally I think @diogotcorreia's method of modifying the data via SQL feels a little cleaner but OTOH we need to modify the SQL dump anyways for the search path. (Postgres really ought to have a flag to just allow it.)  
This is not something that needs to be implemented in this PR though.

Once that is fixed, this looks very good to me and we should have it.
