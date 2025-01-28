From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matter-server: No easy way to deal with outdated PAA certificates
Date: Tue, 28 Jan 2025 19:24:08 +0000
Message-ID: <377136.c2619874671@nixpkgs.nixlore.dev>
In-Reply-To: <377136@nixpkgs.nixlore.dev>
References: <377136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377136#issuecomment-2619874671
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the great issue write-up! An option to (or not to) use the vendored PAA certificates, as well as a parameter to override the supplied PAA certs, sounds prudent. I'll get on that.

As for the certificate freshness, the development certs are updated about once per year (https://github.com/project-chip/connectedhomeip/commits/master/credentials/development), so I haven't felt a pressing need to find another reproducible solution. That said, it looks like the certs we're shipping are not the most recent. This indicates the current system isn't working.

I don't have a ton of knowledge packaging for nixpkgs, but I anticipated bots would've updated the hash in the PAA certs' source link. I'll follow up to see if that really does exist, and if so, how to opt into it.
