From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 17 Jun 2025 18:50:29 +0000
Message-ID: <406725.r2936747512@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#pullrequestreview-2936747512
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> add nordvpn.desktop to fix nordvpn login

I can confirm that login with desktop link integration works as expected via browser on KDE!

> While I try to get meshnet up and running, I'd like to avoid blocking on it and add the change in the next PR.

I've fine with meshnet in the next PR and getting the current features here merged.

My test branch for reference:
- https://github.com/SanferDsouza/nixpkgs/compare/nordvpn...ruffsl:nordvpn-ruffsl
- b7625f3f8be213533759d90e0c17abec10fba3fa

Reviewed-by: ruffsl <ruffsl@users.noreply.github.com>
