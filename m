From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .inputDerivation broken for __structuredAttrs derivations
Date: Wed, 19 Jun 2024 17:26:54 +0000
Message-ID: <321005.c2179212153@nixpkgs.nixlore.dev>
In-Reply-To: <321005@nixpkgs.nixlore.dev>
References: <321005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321005#issuecomment-2179212153
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain derivation attribute values such as `foo = { bar = 10; }` are only valid with __structuredAttrs, so that wouldn't quite work :)
