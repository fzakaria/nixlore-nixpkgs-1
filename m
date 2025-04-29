From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Tue, 29 Apr 2025 10:57:30 +0000
Message-ID: <356477.c2838320953@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2838320953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH, I *never saw the `config.warnings` before, and I wonder who looks at it.

nixos-rebuild does, it is how all module warnings work.
