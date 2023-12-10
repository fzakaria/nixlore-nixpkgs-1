From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmk: fixup avr CFLAGS for darwin, add smoke test
Date: Sun, 10 Dec 2023 08:07:39 +0000
Message-ID: <273047.c1848889518@nixpkgs.nixlore.dev>
In-Reply-To: <273047@nixpkgs.nixlore.dev>
References: <273047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273047#issuecomment-1848889518
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin shouldn't time out now that avr-gcc8 has made it into unstable

@ofborg build qmk
