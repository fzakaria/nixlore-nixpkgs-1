From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: conditionally leave out some upstream units
Date: Wed, 19 Mar 2025 15:59:08 +0000
Message-ID: <374214.c2737192123@nixpkgs.nixlore.dev>
In-Reply-To: <374214@nixpkgs.nixlore.dev>
References: <374214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374214#issuecomment-2737192123
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco applied your suggestions! Added changes to the systemd packge, though they all exist in passthru, so we shouldn't incur the cost of a rebuild.
