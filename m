From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add necessary details to understand dep propagation
Date: Thu, 10 Jul 2025 06:42:05 +0000
Message-ID: <423954.c3055846343@nixpkgs.nixlore.dev>
In-Reply-To: <423954@nixpkgs.nixlore.dev>
References: <423954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423954#issuecomment-3055846343
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbf, i don't understand mathematical logic, but I do dig that you specified the inputs' purpose.

Should `*checkInputs` be added into the table? At least they more or less correspond to `*buildInputs`, but are limited to `checkPhase` or `installCheckPhase`.
