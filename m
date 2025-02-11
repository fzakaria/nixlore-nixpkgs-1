From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Tue, 11 Feb 2025 14:58:25 +0000
Message-ID: <380987.c2651072092@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#issuecomment-2651072092
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I uncomment the virtualisation.vlans line, the test now fails.

@alyssais Put in a different way, with this change your test would always be expected to fail for a regular (non-test) NixOS system that does not have explicit `hosts`-entries or DNS records for its FQDN set up. It only works _because_ its run in the test environment.
