From: "JZL" <JZL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 1.3.2a -> 2.2.3
Date: Sun, 19 May 2024 18:40:09 +0000
Message-ID: <312788.c2119325364@nixpkgs.nixlore.dev>
In-Reply-To: <312788@nixpkgs.nixlore.dev>
References: <312788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312788#issuecomment-2119325364
X-GitHub-Login: JZL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try again  with ofborg please.

I added the simple
```
buildInputs = lib.optional stdenv.isDarwin libiconv;
```
which I hoped would work. When I use the github nixos runner on macos it builds great (on their M1 and non-M1 versions). Annoyingly, when I tried to recapitulate the old error, it gives a different iconv-related error so I can't be 100% sure. But I still think this could work
