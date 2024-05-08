From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-asn-qr-codes: init at 0.2.0
Date: Wed, 08 May 2024 10:00:47 +0000
Message-ID: <310062.c2100216238@nixpkgs.nixlore.dev>
In-Reply-To: <310062@nixpkgs.nixlore.dev>
References: <310062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310062#issuecomment-2100216238
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a upstream PR to remove `argparse` from the depedency list as it's part of the python stdlib since python 3.2.

https://github.com/entropia/paperless-asn-qr-codes/pull/21
