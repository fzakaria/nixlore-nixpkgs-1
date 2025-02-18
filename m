From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 18 Feb 2025 18:33:24 +0000
Message-ID: <375551.c2666564612@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-2666564612
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a fallback network config that enables DHCPv4 on all ethernet interfaces not matched, because I noticed private networks are not listed in server metadata.
