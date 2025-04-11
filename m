From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Fri, 11 Apr 2025 11:16:27 +0000
Message-ID: <348290.c2796610737@nixpkgs.nixlore.dev>
In-Reply-To: <348290@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#issuecomment-2796610737
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @misuzu The `DynamicUser=true` works now with secrets with the changes to [TimothyYe/godns#270](https://github.com/TimothyYe/godns/pull/270).
> 
> Do you have some ready to use example configuration?

Yes, with [this config](https://github.com/NixOS/nixpkgs/pull/348290/files#diff-afe502abc995bbda36b47c51fadcb8917d0c621d9f0c0e45f1d4f6f0da31df48R40) in combination with the `loadCredential` [here](https://github.com/NixOS/nixpkgs/pull/348290/files#diff-afe502abc995bbda36b47c51fadcb8917d0c621d9f0c0e45f1d4f6f0da31df48R60) it does work.
