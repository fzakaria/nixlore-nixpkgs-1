From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterfox: init at 119.0
Date: Fri, 19 Jan 2024 20:42:56 +0000
Message-ID: <268357.r1833649368@nixpkgs.nixlore.dev>
In-Reply-To: <268357@nixpkgs.nixlore.dev>
References: <268357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268357#pullrequestreview-1833649368
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see how the user is supposed to use this declaratively? The closes option i can find is [`programs.firefox.profiles.<name>.extraConfig`](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.firefox.profiles._name_.extraConfig) in home-manager, but it only accepts values known at eval-time.

>  Is there an ETA when this does get merged?

There are too few reviewers for the current influx of PRs, there are no guarantees...
