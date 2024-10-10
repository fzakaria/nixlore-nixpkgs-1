From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: fix cross with Clang
Date: Thu, 10 Oct 2024 19:06:06 +0000
Message-ID: <347711.c2405843359@nixpkgs.nixlore.dev>
In-Reply-To: <347711@nixpkgs.nixlore.dev>
References: <347711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347711#issuecomment-2405843359
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It technically isn't, but the shell is, so `makeFlags+=" CC=$CC"` would be just as unfortunate but less robust.
