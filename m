From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings commandLineArgs on an overlay for vscode breaks the ability to open files thru the cli with it
Date: Thu, 21 Nov 2024 18:51:31 +0000
Message-ID: <357956.c2492017167@nixpkgs.nixlore.dev>
In-Reply-To: <357956@nixpkgs.nixlore.dev>
References: <357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357956#issuecomment-2492017167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did it in a similar way by grabbing the .code-wrapped executable that the code script uses

Sent from Proton Mail Android

-------- Original Message --------
On 11/21/24 1:48 PM, Masum Reza  wrote:

> A good way to test this would be:
>
> nix-shell -p vscode
> code --disable-font-subpixel-positioning hello.txt
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/357956#issuecomment-2492010695), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/A7PKJTJLDJGI3XCLSULRZR32BYTHZAVCNFSM6AAAAABSHUQLEGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIOJSGAYTANRZGU).
> You are receiving this because you authored the thread.Message ID: ***@***.***>
