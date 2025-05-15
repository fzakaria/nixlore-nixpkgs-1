From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Thu, 15 May 2025 02:22:44 +0000
Message-ID: <404871.c2882027177@nixpkgs.nixlore.dev>
In-Reply-To: <404871@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2882027177
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the arbitrary port variable, turned settings into a submodule, and made an attempt at the env substitution

A quick question though, are you absolutely sure we have to use `chmod 644`? Cause that makes the file world readable, and it's not exactly,,, safe for secrets to be world readable
