From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Mon, 22 Apr 2024 09:20:51 +0000
Message-ID: <297775.c2068906166@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2068906166
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's trying to invoke an executable `security` and it's not available?
