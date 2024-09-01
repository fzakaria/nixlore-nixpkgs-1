From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: Get python from buildPackages for cross compilation
Date: Sun, 01 Sep 2024 20:29:07 +0000
Message-ID: <338865.c2323487367@nixpkgs.nixlore.dev>
In-Reply-To: <338865@nixpkgs.nixlore.dev>
References: <338865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338865#issuecomment-2323487367
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is pinning to 3.11 necessary? We'll stop recursing into it come december.

Pinning 3.11 was due to 3.12 removing imp, which could probably be fixed with imp -> importlib
