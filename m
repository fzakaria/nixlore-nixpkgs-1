From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Sun, 29 Jun 2025 20:43:16 +0000
Message-ID: <419402.r2969439701@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#pullrequestreview-2969439701
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overriding installCheckPhase like this skips the actual version checking(!). Try `preInstallCheck` instead.

And rebase on top of master? It seems that `versionCheckKeepEnvironment = [ "HOME" ];` isn't doing its thing, and the version check fails when I made the above change locally.
