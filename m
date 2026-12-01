From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.shiroa: shiroa CLI not being installed
Date: Tue, 01 Dec 2026 21:16:23 +0000
Message-ID: <414134.c7326004021@nixpkgs.nixlore.dev>
In-Reply-To: <414134@nixpkgs.nixlore.dev>
References: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134#issuecomment-7326004021
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is not a bug since `shiroa` is a typst package and _distinct_ from `shiroa-cli`, I'll be closing this. A typst package can never be a CLI program, and can also not include one.
