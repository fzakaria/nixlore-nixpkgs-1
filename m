From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 104.1 -> 105.1
Date: Wed, 18 Jun 2025 02:28:25 +0000
Message-ID: <415706.r2937553947@nixpkgs.nixlore.dev>
In-Reply-To: <415706@nixpkgs.nixlore.dev>
References: <415706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415706#pullrequestreview-2937553947
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssl can be moved to checkInputs, if it's used only for tests.
