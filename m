From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nssmdns: Fix configuration location
Date: Thu, 21 Mar 2024 17:31:39 +0000
Message-ID: <297755.c2013135791@nixpkgs.nixlore.dev>
In-Reply-To: <297755@nixpkgs.nixlore.dev>
References: <297755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297755#issuecomment-2013135791
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't have minded there being some advice somewhere but I'm not sure where it could be added.

I originally enabled nss-mdns through the Avahi module but I've since had to go manual because that only supports adding the `*_minimal` variant of the nssModule to `nsswitch.conf`. And there's no nssmdns module.
