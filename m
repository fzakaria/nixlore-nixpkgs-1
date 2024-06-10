From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.2 -> 2.2.3
Date: Mon, 10 Jun 2024 00:06:17 +0000
Message-ID: <318545.c2156912613@nixpkgs.nixlore.dev>
In-Reply-To: <318545@nixpkgs.nixlore.dev>
References: <318545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318545#issuecomment-2156912613
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien: Hm, weird... I can reproduce the same one sometimes, so my guess is it's some kind of race condition. The same issue is happening on 2.2.2 as well, btw.
