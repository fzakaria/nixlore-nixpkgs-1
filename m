From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vale-ls: init at 0.3.7-unstable-2024-03-13
Date: Wed, 01 May 2024 17:59:33 +0000
Message-ID: <304375.c2088849069@nixpkgs.nixlore.dev>
In-Reply-To: <304375@nixpkgs.nixlore.dev>
References: <304375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304375#issuecomment-2088849069
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Rebased on latest master)

Okay this is interesting. When I build from my local copy I get the cargoHash specified in the derivation, but when I do `nix build github:jansol/nixpkgs/vale-ls#vale-ls` I get the one in your error message.
