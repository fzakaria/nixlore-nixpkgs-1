From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 25 Nov 2025 11:38:43 +0000
Message-ID: <412768.c3575221245@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3575221245
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was coming at this from the perspective of a nixpkgs user whose previous no-rebuild overrides suddenly started being heavy after a channel bump, and from that perspective I don't think getExe is problematic.

Exactly this. This is causing tons of rebuilds in my downstream project. I really think it is a step in the wrong direction and it breaks downstream users in a terrible way.
