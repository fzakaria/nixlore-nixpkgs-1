From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Sat, 05 Jul 2025 09:56:37 +0000
Message-ID: <330190.c3038652186@nixpkgs.nixlore.dev>
In-Reply-To: <330190@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#issuecomment-3038652186
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was ifc support default-disabled? According to https://github.com/NixOS/nixpkgs/issues/370121 this is functionality not just required by obscure plugins but by core functionality. This should probably be default-enabled.
