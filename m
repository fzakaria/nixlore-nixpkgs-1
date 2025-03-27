From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/66] GNOME Updates for Staging
Date: Thu, 27 Mar 2025 17:04:27 +0000
Message-ID: <393771.c2758802231@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771#issuecomment-2758802231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these still have not been reviewed.

Also we do not typically do the major bump separately because it s easier to have a single point for reviews and there are often interdependencies.

For example:
- glycin loaders needst to be bumped in lockstep with loupe
- libmsgraph with gvfs
- gstreamer bumps are independent in #390268
