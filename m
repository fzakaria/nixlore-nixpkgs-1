From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build on `x86_64-darwin`
Date: Sat, 28 Sep 2024 13:10:10 +0000
Message-ID: <344906.c2380635330@nixpkgs.nixlore.dev>
In-Reply-To: <344906@nixpkgs.nixlore.dev>
References: <344906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344906#issuecomment-2380635330
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does somebody know what the ofborg errors for darwin mean?

The NixOS tests cannot be executed on darwin since that is another architecture.
