From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Sat, 05 Oct 2024 11:45:38 +0000
Message-ID: <343101.c2395029541@nixpkgs.nixlore.dev>
In-Reply-To: <343101@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#issuecomment-2395029541
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting that to "In progress" again: the motivation for this PR is to package py3dtiles, but we are actually questioning this dependency (because it is a fork of mapbox/earcut, which is more active today). It might make more sense to package this latter package if it is satisfactory for py3dtiles.
