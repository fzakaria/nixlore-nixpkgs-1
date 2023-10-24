From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bittorrent NixOS Test: Un-Uncomment seeder takedown
Date: Tue, 24 Oct 2023 00:08:53 +0000
Message-ID: <262975.c1776249176@nixpkgs.nixlore.dev>
In-Reply-To: <262975@nixpkgs.nixlore.dev>
References: <262975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262975#issuecomment-1776249176
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested the changes, but I think the commit message looks a bit weird. According to the git log, it seems more conventional to use either `nixos/tests: made xyz changes to <service>` or `nixos/tests/<service>: made xyz changes`
