From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Sun, 29 Jun 2025 20:45:18 +0000
Message-ID: <419402.c3017090050@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3017090050
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And rebase on top of master? It seems that `versionCheckKeepEnvironment = [ "HOME" ];` isn't doing its thing, and the version check fails when I made the above change locally.

Confirmed; the check works when using `preInstallCheck` and rebasing on master.
