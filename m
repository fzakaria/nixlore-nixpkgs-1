From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 02:09:05 +0000
Message-ID: <414584.c2954453099@nixpkgs.nixlore.dev>
In-Reply-To: <414584@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#issuecomment-2954453099
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will setting $QUINT_HOME have any side effects?

Not any undesirable ones. I've added this env var to Quint only for the nix package to be able to set it
