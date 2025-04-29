From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Tue, 29 Apr 2025 09:05:43 +0000
Message-ID: <356477.c2838023183@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2838023183
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By reproduce, do you mean that the warning is working for you?

I expected `nixos-rebuild dry-build` to show this warning, the same way it warns me of NixOS options renamed and alike. TBH, I *never saw the `config.warnings` before, and I wonder who looks at it.
