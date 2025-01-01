From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: add support for hashed certificates
Date: Wed, 01 Jan 2025 17:43:21 +0000
Message-ID: <303265.c2567091447@nixpkgs.nixlore.dev>
In-Reply-To: <303265@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265#issuecomment-2567091447
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano would you like to at least get your work on the `cacert` package merged in, since that is independent of the problem you mention?
Once the new "hashed" output is available in the package itself, we can try to come up with something that works for the NixOS module.
