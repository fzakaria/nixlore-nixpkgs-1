From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gss
Date: Sat, 20 Jul 2024 16:14:56 +0000
Message-ID: <328689.c2241196026@nixpkgs.nixlore.dev>
In-Reply-To: <328689@nixpkgs.nixlore.dev>
References: <328689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328689#issuecomment-2241196026
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/317260 this looks a bit suspicious but it's just a guess. The testing infrastructure doesn't check if things like this don't subtly break compilation for anyone using non-standard gcc.{arch,tune} @alyssais
