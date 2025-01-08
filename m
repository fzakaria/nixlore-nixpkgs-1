From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Wed, 08 Jan 2025 23:58:18 +0000
Message-ID: <365287.c2578906445@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-2578906445
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any icon theme that has the required icons should work, but they look like Papirus to me. I'm thinking this is an environment specific issue unrelated to Limo, because Limo is simply pulling from the system icon theme. @MattSturgeon that environment variable definitely shouldn't be unset normally, unless you're using a do-it-yourself WM like Sway.
