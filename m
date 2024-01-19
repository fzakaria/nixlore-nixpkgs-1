From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Fri, 19 Jan 2024 02:30:18 +0000
Message-ID: <281075.c1899544047@nixpkgs.nixlore.dev>
In-Reply-To: <281075@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#issuecomment-1899544047
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a lot of options, but I don't see why these shouldn't be documented to the users. The way I see it, it's better to move as much of the work users must do into nix rather than other formats or documentation.

I disagree with this. There has already been a big discussion around this topic in [RFC 42, part 2](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count), where it was generally agreed upon that we should be a bit limited with what options we declare. Maintaining everyones documentation and config schema is not a viable option. I don't think this mass influx of option declarations is a good idea, even if I might be inclined to agree that it looks better in the manual or on search.nixos.org.

That being said, I do think there are some other very welcome changes in this PR.
