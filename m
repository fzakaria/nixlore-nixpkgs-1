From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.coreapi: drop
Date: Fri, 22 Nov 2024 06:54:49 +0000
Message-ID: <350172.c2492994037@nixpkgs.nixlore.dev>
In-Reply-To: <350172@nixpkgs.nixlore.dev>
References: <350172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350172#issuecomment-2492994037
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`djangorestframework` is being weird about disabling some specific tests that need coreapi, so we'll probably need to patch them out.
