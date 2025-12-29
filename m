From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Mon, 29 Dec 2025 23:48:09 +0000
Message-ID: <409229.c3697820654@nixpkgs.nixlore.dev>
In-Reply-To: <409229@nixpkgs.nixlore.dev>
References: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229#issuecomment-3697820654
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee I've taken a whack at it and opened ~~#475177~~ #475182, which seems to work on my end.
(made sure speechd was stopped, built with nixpkgs-review, started speechd in the environment, made sure `which` pointed to a new binary, checked logs to make sure patch was actually applied during compile)
