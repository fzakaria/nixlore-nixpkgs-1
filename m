From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Wed, 25 Oct 2023 17:34:23 +0000
Message-ID: <263283.c1779746741@nixpkgs.nixlore.dev>
In-Reply-To: <263283@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#issuecomment-1779746741
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried updating to 0.1.0, ruff-lsp failed to build on darwin due to some failing tests (which were disabled on linux), so we might have to wait for #262733 if this is still the case
