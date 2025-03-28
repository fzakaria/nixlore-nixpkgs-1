From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:16:15 +0000
Message-ID: <394041.c2762104471@nixpkgs.nixlore.dev>
In-Reply-To: <394041@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#issuecomment-2762104471
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PostgREST supports [loading parts of the configuration from the database](https://docs.postgrest.org/en/stable/references/configuration.html#in-database-configuration). This is enabled by default. I wonder whether we should override the default, to have users opt-in to non-nix config intentionally.

Agree, it should be opt-in. Otherwise it would be very surprising behavior for NixOS users.
