From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.trimesh: 4.6.10 -> 4.6.11
Date: Sun, 08 Jun 2025 03:09:26 +0000
Message-ID: <414564.c2953467702@nixpkgs.nixlore.dev>
In-Reply-To: <414564@nixpkgs.nixlore.dev>
References: <414564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414564#issuecomment-2953467702
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it fine to use for `passthru.optional-dependencies` though? If you need to override transitive dependencies you should be using an overlay anyway.
