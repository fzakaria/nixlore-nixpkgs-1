From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usbutils is missing usbreset binary
Date: Wed, 24 Jul 2024 13:22:27 +0000
Message-ID: <329617.c2247924793@nixpkgs.nixlore.dev>
In-Reply-To: <329617@nixpkgs.nixlore.dev>
References: <329617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329617#issuecomment-2247924793
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`usbreset` doesn't have a man page, so `man` not working is expected.
You can test #329651 to see if the binary itself works as hoped.
