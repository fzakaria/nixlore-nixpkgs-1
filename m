From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.11.61 -> 1.11.63
Date: Fri, 29 Mar 2024 06:12:19 +0000
Message-ID: <299820.c2026729348@nixpkgs.nixlore.dev>
In-Reply-To: <299820@nixpkgs.nixlore.dev>
References: <299820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299820#issuecomment-2026729348
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is pinned to electron_28 in all-packages.nix

28 Mar 2024 23:41:19 Felix Uhl ***@***.***>:

> 
> ***@***.**** approved this pull request.
> 
> Tried to build with *nix-shell -p nixpkgs-review --run "nixpkgs-review pr 299820"* first, but that built *element-web* instead (though successfully).
> 
> Instead, *nix build .#element-desktop && ./result/bin/element-desktop* worked as expected on aarch64-darwin. I tested the app and was able to sign in and send messages 👍
> 
> @yu-re-ka[https://github.com/yu-re-ka] *element-desktop.nix* uses *electron*, which is already version 29.1.4. So I'd say there's nothing to be done regarding that, right?
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/299820#pullrequestreview-1967482930], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZINWJNK4VJANDDPEITY2SE75AVCNFSM6AAAAABFNMY2XCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTSNRXGQ4DEOJTGA].
> You are receiving this because you were mentioned.
> [Tracking image][https://github.com/notifications/beacon/AURNSZKMLE2SABW6DR72J5DY2SE75A5CNFSM6AAAAABFNMY2XCWGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTTVIVUDE.gif]
>
