From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liana: 9.0 -> 10.0
Date: Fri, 04 Apr 2025 21:51:01 +0000
Message-ID: <395770.c2779788122@nixpkgs.nixlore.dev>
In-Reply-To: <395770@nixpkgs.nixlore.dev>
References: <395770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395770#issuecomment-2779788122
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `version = "10.0"; # keep in sync with lianad`, where is the `lianad` PR?

Here https://github.com/NixOS/nixpkgs/pull/395769

It's not essential that they're "atomically" in sync, or anything. `liana` is a GUI application and `lianad` is a daemon + CLI.
