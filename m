From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: assert `open` option is manually set on drivers >= 560
Date: Fri, 13 Sep 2024 14:38:33 +0000
Message-ID: <339025.c2349118310@nixpkgs.nixlore.dev>
In-Reply-To: <339025@nixpkgs.nixlore.dev>
References: <339025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339025#issuecomment-2349118310
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could also fixed by allowing to define custom message for such options. https://github.com/NixOS/nixpkgs/pull/338362 improved message, but it is still bad because it isn't custom. @SuperSandro2000
Personally I think assertions are good enough.
