From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 02 Aug 2024 16:42:17 +0000
Message-ID: <313634.c2265773351@nixpkgs.nixlore.dev>
In-Reply-To: <313634@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#issuecomment-2265773351
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok, thanks. Turns out I was missing another thing - `AF_UNIX` in `RestrictAddressFamilies` . Postgresql can be used with unix sockets which I was trying to configure, but got confused with these users. Should it be included by default maybe?
