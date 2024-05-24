From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: drop BindPaths from systemd service
Date: Fri, 24 May 2024 09:24:09 +0000
Message-ID: <309341.c2129055022@nixpkgs.nixlore.dev>
In-Reply-To: <309341@nixpkgs.nixlore.dev>
References: <309341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309341#issuecomment-2129055022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bind mount is entirely unnecessary, because migrations have been working even with the misconfigured `BindPaths`. Please remove it.
