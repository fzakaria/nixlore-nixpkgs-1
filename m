From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clamav: ensure freshclam starts first
Date: Tue, 28 Nov 2023 11:55:23 +0000
Message-ID: <270290.c1829692572@nixpkgs.nixlore.dev>
In-Reply-To: <270290@nixpkgs.nixlore.dev>
References: <270290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270290#issuecomment-1829692572
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I hadn't noticed that you've already set `serviceConfig.StateDirectory`, my local system's nixpkgs-unstable hadn't had caught up yet so I was still getting the error. I dropped the `preStart` commit now
