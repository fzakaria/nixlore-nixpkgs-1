From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.1.2 -> 3.1.4
Date: Tue, 24 Sep 2024 13:09:27 +0000
Message-ID: <344149.c2371229735@nixpkgs.nixlore.dev>
In-Reply-To: <344149@nixpkgs.nixlore.dev>
References: <344149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344149#issuecomment-2371229735
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to GHSA-62c8-mh53-4cqv, any Traefik v3 version before 3.1.3 is affected. As 24.05 is on 3.0.4 it should probably also be updated. I will prepare a PR.
