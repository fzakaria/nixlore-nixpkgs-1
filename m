From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php.overrideAttrs throws an error for ({ }) and (final: prev: { }) overrides
Date: Sun, 17 Nov 2024 06:46:45 +0000
Message-ID: <356639.c2480960966@nixpkgs.nixlore.dev>
In-Reply-To: <356639@nixpkgs.nixlore.dev>
References: <356639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356639#issuecomment-2480960966
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the `composeOverrides` function defined in `php/generic.nix` could be replaced with `lib.toExtension` and `lib.composeExtensions` and that would fix the issue.
