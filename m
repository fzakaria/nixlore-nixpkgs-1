From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardened kernel: test 6.6 & remove obsolete 4.14 from patches.json
Date: Fri, 29 Dec 2023 16:18:55 +0000
Message-ID: <274275.c1872198407@nixpkgs.nixlore.dev>
In-Reply-To: <274275@nixpkgs.nixlore.dev>
References: <274275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274275#issuecomment-1872198407
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing it from the JSON while the update script still finds it means that the update script tries to add it back every time.
