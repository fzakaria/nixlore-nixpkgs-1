From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Mon, 24 Mar 2025 19:36:53 +0000
Message-ID: <392495.c2749208300@nixpkgs.nixlore.dev>
In-Reply-To: <392495@nixpkgs.nixlore.dev>
References: <392495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495#issuecomment-2749208300
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron I asked the same, evidently this handles it:

https://github.com/NixOS/nixpkgs/blob/010f3eadf9cb5cdeaa79dc2acd5932ef994609b7/nixos/modules/programs/bat.nix#L28

I haven't had a chance to test it yet, and I didn't see any tests for the module, perhaps adding some in a future PR would be ideal.
