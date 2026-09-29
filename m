From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WezTerm lost bunderIdentifier in macOS `InputMethodKit`
Date: Tue, 29 Sep 2026 19:42:32 +0000
Message-ID: <285466.c5897376163@nixpkgs.nixlore.dev>
In-Reply-To: <285466@nixpkgs.nixlore.dev>
References: <285466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285466#issuecomment-5897376163
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This appears to have been fixed by https://github.com/wezterm/wezterm/pull/6886, which changed the Darwin package so the real binaries live inside WezTerm.app and $out/bin links back into the bundle~~

Actual reason for being able to close below
