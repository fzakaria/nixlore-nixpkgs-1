From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:25:25 +0000
Message-ID: <329822.c2249483377@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822#issuecomment-2249483377
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's very surprising. Were those individual failures or cascading from a single one? Either way, I can look into it later today.

so i think i just built one package at a time and i was overrideing cmake to cmake2 (which was the one with strictDeps fixed) so it shouldn't have been a cascade of failures.
