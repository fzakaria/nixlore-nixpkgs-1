From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Fri, 06 Sep 2024 21:19:11 +0000
Message-ID: <339787.c2334825152@nixpkgs.nixlore.dev>
In-Reply-To: <339787@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#issuecomment-2334825152
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My concern is that there could be a complaint about bloat because maybe only one of them is needed

Yes, due to potentially different hardware configurations and considering that the initrd image size will increase, it would be reasonable to only require evdev to be added by the NixOS module IMO. With either of the two options, they are still added to the initrd, which increases its size and may limit the number of generations. Not sure how big they really are, though. Maybe we could consider adding the generic touch modules?

I haven't seen the i2c-designware modules before, so I will likely test this myself with them tomorrow.
