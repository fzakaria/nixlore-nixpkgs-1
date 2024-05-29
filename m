From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetty: 12.0.8 -> 12.0.9, jetty_11: remove
Date: Wed, 29 May 2024 13:08:15 +0000
Message-ID: <315562.c2137375624@nixpkgs.nixlore.dev>
In-Reply-To: <315562@nixpkgs.nixlore.dev>
References: <315562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315562#issuecomment-2137375624
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have a PR to update Jetty 12. See #310877

plantuml-server uses Jetty 11 and is not compatible with Jetty 12. See https://github.com/NixOS/nixpkgs/pull/267560 and  deae39af435a3088be677dbeb88a0167fd4682c4
