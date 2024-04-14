From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Icecast: add test module and minor fix.
Date: Sun, 14 Apr 2024 01:21:29 +0000
Message-ID: <303027.c2053835935@nixpkgs.nixlore.dev>
In-Reply-To: <303027@nixpkgs.nixlore.dev>
References: <303027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303027#issuecomment-2053835935
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are limitations in the icecast module; I'm not really happy with my [local changes](https://github.com/jcumming/nixpkgs/blob/jcumming-master/nixos/modules/services/audio/icecast.nix#L77-L96), so I haven't pushed them upstream yet. 

I use it as a mpd output, so I can stream through ssh tunnels and as an adaptor to attach dumb devices. 

I'll noodle a bit more, but a few of the things I'd like to fix are:
 - being able to use env vars or a passwd file for secrets to keep them out of config files and out of the store
 - multiple listening ports
 - ssl certs

Anything else?
