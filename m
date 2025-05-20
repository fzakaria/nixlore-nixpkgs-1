From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Tue, 20 May 2025 19:48:22 +0000
Message-ID: <404871.c2895663652@nixpkgs.nixlore.dev>
In-Reply-To: <404871@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2895663652
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not send a PR upstream to allow passing secrets by file path? This is what I did with Draupnir to solve the config subtitution/world readable part, by using systemd secrets with 000 permissions.
