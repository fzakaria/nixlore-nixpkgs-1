From: "JustWhateverIOnlyWantBetterCodeView" <JustWhateverIOnlyWantBetterCodeView@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default firewall blocks guest-to-guest communication in libvirt
Date: Wed, 27 Nov 2024 11:09:02 +0000
Message-ID: <359541.c2503591736@nixpkgs.nixlore.dev>
In-Reply-To: <359541@nixpkgs.nixlore.dev>
References: <359541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359541#issuecomment-2503591736
X-GitHub-Login: JustWhateverIOnlyWantBetterCodeView
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that the reverse path filter should only apply to packets on input chain and it shouldn't drop forwarded packets.
