From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 15:13:53 +0000
Message-ID: <345948.c2388939134@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2388939134
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this. It's cursed when pytest does it, and it's even more cursed when we're the ones maintaining it. I don't not like this enough to just hard -2 this, but do we really have to? Maybe we should just add `self.assertEquals` or similar?
