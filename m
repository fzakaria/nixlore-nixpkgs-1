From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix standalone on MacOS's system string is `arm64-apple-darwin` and not `aarch64-darwin`
Date: Tue, 22 Apr 2025 23:23:35 +0000
Message-ID: <401364.c2826946276@nixpkgs.nixlore.dev>
In-Reply-To: <401364@nixpkgs.nixlore.dev>
References: <401364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401364#issuecomment-2826946276
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh! Can you reference issues/prs/rfcs/etc for that change?

On Tue, Apr 22, 2025, at 6:55 PM, Tristan Ross wrote:
> This isn't an error within nix itself, we switched things in nixpkgs on purpose due to Apple using `arm64` instead of `aarch64`.
>
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/401364>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLHLZSBLOHHFM44WBBD223CHPAVCNFSM6AAAAAB3T7GUZ6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMRSGY2DKNRVG4>.
> You are receiving this because you are subscribed to this thread.Message ID: ***@***.***>
>
> *RossComputerGuy* left a comment (NixOS/nixpkgs#401364) <https://github.com/NixOS/nixpkgs/issues/401364>
> This isn't an error within nix itself, we switched things in nixpkgs on purpose due to Apple using `arm64` instead of `aarch64`.
>
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/401364>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLHLZSBLOHHFM44WBBD223CHPAVCNFSM6AAAAAB3T7GUZ6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMRSGY2DKNRVG4>.
> You are receiving this because you are subscribed to this thread.Message ID: ***@***.***>
>
