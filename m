From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-settings: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Wed, 25 Sep 2024 17:22:22 +0000
Message-ID: <344472.c2374714840@nixpkgs.nixlore.dev>
In-Reply-To: <344472@nixpkgs.nixlore.dev>
References: <344472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344472#issuecomment-2374714840
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it actually need to link libEGL, in addition to libwayland-client?  If so, it probably needs libGL in buildInputs.
