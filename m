From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Mon, 28 Apr 2025 14:54:32 +0000
Message-ID: <402297.c2835527573@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-2835527573
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would just be for a sandboxed builder, as in the derivation's `builder` attribute, as opposed to a shell. (I think @Atemu was talking about sandboxed Gradle execution, but I could be wrong).

If not, yeah, we'll likely need an Android wrapped gradle.
