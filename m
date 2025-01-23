From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Thu, 23 Jan 2025 17:36:26 +0000
Message-ID: <375943.c2610534938@nixpkgs.nixlore.dev>
In-Reply-To: <375943@nixpkgs.nixlore.dev>
References: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943#issuecomment-2610534938
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I certainly don't see anything like this anywhere upstream. I just tried the container and it starts up fine, running `cscli` interactively within it works as expected too.

The only compilation instructions I can find seem to be here, but I don't see anything out of the ordinary for different architectures: https://docs.crowdsec.net/docs/getting_started/install_source/
