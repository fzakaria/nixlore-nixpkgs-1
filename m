From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sun, 31 Mar 2024 22:06:32 +0000
Message-ID: <281975.c2028924279@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2028924279
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i definitely think it would benefit end users if, at minimum, the trezor-suite package noted the requirement to set services.trezord.enable = true.

I can add that to #300561 but I'm not really sure how. Do we have a "installNotes" for meta or something?
