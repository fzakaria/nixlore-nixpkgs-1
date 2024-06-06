From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Thu, 06 Jun 2024 14:39:46 +0000
Message-ID: <280554.c2152709778@nixpkgs.nixlore.dev>
In-Reply-To: <280554@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#issuecomment-2152709778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've build webkitgtk_6_0, webkitgtk, webkitgtk_4_1 and webkitgtk.overrideAttrs { enableExperimental = true; } locally after a rebase and things work as expected.
