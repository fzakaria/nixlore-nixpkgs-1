From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Mon, 24 Feb 2025 00:39:49 +0000
Message-ID: <377863.r2635848201@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#pullrequestreview-2635848201
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally call an attribute directly instead of calling it over `passthru`
