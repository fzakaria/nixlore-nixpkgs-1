From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Wed, 05 Nov 2025 00:13:04 +0000
Message-ID: <417435.c3488512952@nixpkgs.nixlore.dev>
In-Reply-To: <417435@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#issuecomment-3488512952
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could a socat module be added to this? things like the SMlight radios can tunnel serial over the network for otbr.

here is the command that I used and worked for me, though I'm not sure if every option on it is necessary. I think I got it from the home assistant module?

`
socat -d pty,raw,echo=0,link=/tmp/ttyOTBR,ignoreeof tcp:10.48.1.34:6638
`
