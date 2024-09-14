From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{polars,lancedb,pylance}: update and fix
Date: Sat, 14 Sep 2024 15:18:38 +0000
Message-ID: <341606.c2351028503@nixpkgs.nixlore.dev>
In-Reply-To: <341606@nixpkgs.nixlore.dev>
References: <341606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341606#issuecomment-2351028503
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, just tested polars on master and its broken for darwin, which in turn means pylance and lancedb are broken. So this PR at least improves the situation by one on darwin
