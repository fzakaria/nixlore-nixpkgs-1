From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Tue, 11 Jun 2024 18:29:32 +0000
Message-ID: <287105.c2161372380@nixpkgs.nixlore.dev>
In-Reply-To: <287105@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#issuecomment-2161372380
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way this PR is written, this networkd configuration will clash with e.g. NetworkManager and probably break. So it seems to me like we should rather just work on merging #264967.

I will not be pushing on getting this merged. I acknowledge that my network knowledge may result in some blindness here and there.
