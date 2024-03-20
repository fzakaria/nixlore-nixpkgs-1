From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Wed, 20 Mar 2024 10:59:18 +0000
Message-ID: <296950.c2009298827@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2009298827
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now, just one thing: verify if it builds with `strictDeps = true`. If it fails, mark as false and comment why the failure.

Seems to build just fine with `strictDeps = true`. Not entirely sure what that does. Would it be better if it was enabled in this package?
