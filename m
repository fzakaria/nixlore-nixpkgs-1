From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.prometheus.alertmanagerIrcRelay: fix `network-online.target`
Date: Sun, 11 May 2025 06:12:20 +0000
Message-ID: <403118.c2869527307@nixpkgs.nixlore.dev>
In-Reply-To: <403118@nixpkgs.nixlore.dev>
References: <403118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403118#issuecomment-2869527307
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As also proposed in #282795?

Thanks for reviewing.

I am not entirely sure about the target to use… as internet connection is not really needed for `alertmanager-irc-relay` to start. It should automatically connect as soon as the IRC server is connectable.

Closing this in favour of #282795.
