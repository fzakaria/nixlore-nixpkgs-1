From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Mon, 02 Jun 2025 22:05:53 +0000
Message-ID: <412777.c2932672722@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2932672722
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah the resolved module is outdated and doesn't conform to RFC 42 anyway, my plan was to refactor that first then use that in the check.

This was probably referring to the NixOS module

> Odd, everything I can find suggests the opposite. That is that systemd-resolved is the new replacement for avahi but isn't supported by cups yet. No wonder I am getting confused...

> Maybe I am currently migrating in the wrong direction.

systemd-resolved with MulticastDNS=yes is aiming to provide support for host résolution also accessible via its NSS module. This only works for lookups, I think for discovery avahi still needs to be used. At least that's what I've been thinking, someone correct me if I'm wrong.
