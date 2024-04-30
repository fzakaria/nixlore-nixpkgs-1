From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: use rustPlatform.bindgenHook
Date: Tue, 30 Apr 2024 21:39:07 +0000
Message-ID: <308001.c2087423381@nixpkgs.nixlore.dev>
In-Reply-To: <308001@nixpkgs.nixlore.dev>
References: <308001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308001#issuecomment-2087423381
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pr looks good but ofborg darwin failed. We just need to make sure it builds on darwin.
@domenkozar could you verify that this works for you on darwin ?
