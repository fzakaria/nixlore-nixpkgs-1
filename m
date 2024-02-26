From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: miniflux: Setting `CERT_DOMAIN` breaks stuff
Date: Mon, 26 Feb 2024 12:35:56 +0000
Message-ID: <291532.c1964048978@nixpkgs.nixlore.dev>
In-Reply-To: <291532@nixpkgs.nixlore.dev>
References: <291532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291532#issuecomment-1964048978
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Expected behavior
> 
> Setting `CERT_DOMAIN` is not possible, or I get a warning that `CERT_DOMAIN` is unnecessary and might break things.

Alternatively, would you be fine with it just working?
Meaning it would successfully bind on port `443` (as unprivileged user)?
