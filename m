From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Mon, 02 Jun 2025 12:55:31 +0000
Message-ID: <397316.c2930569790@nixpkgs.nixlore.dev>
In-Reply-To: <397316@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#issuecomment-2930569790
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The migration guide for postsrsd says to set:

> - srs-domain to the value from SRS_DOMAIN
> - domains to the list of values from SRS_EXCLUDE_DOMAINS

but these options are no longer exposed from the nixos module. Why is that?
