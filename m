From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Fri, 27 Dec 2024 16:33:51 +0000
Message-ID: <362234.c2563855808@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2563855808
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably have merged this one into `staging-next` – we broke Watchman on Darwin, which breaks Git large repo functionality, Jujutsu large repo functionality, and Django (somehow?). https://github.com/NixOS/nixpkgs/pull/368576 is a stopgap fix though.
