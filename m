From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Wed, 24 Jan 2024 17:51:38 +0000
Message-ID: <281924.c1908639600@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1908639600
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli, oh, so we have a better startup point -- so that's great news!

I'd like to play with that, once I get a staging setup with `nixops-libvirtd`.

So, I guess, it'd be wise to deprecate this PR in favor of the better future implementation.
