From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 120.0 -> 121.3
Date: Wed, 14 Feb 2024 18:50:09 +0000
Message-ID: <287726.c1944406124@nixpkgs.nixlore.dev>
In-Reply-To: <287726@nixpkgs.nixlore.dev>
References: <287726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287726#issuecomment-1944406124
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In microvm.nix?  Somebody recently reported similar in the Matrix room, and it ended up being because of environment.noXlibs.
