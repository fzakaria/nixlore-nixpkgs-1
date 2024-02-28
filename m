From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: unstable-2023-09-17 -> 0.1.3
Date: Wed, 28 Feb 2024 21:52:01 +0000
Message-ID: <273965.c1969981409@nixpkgs.nixlore.dev>
In-Reply-To: <273965@nixpkgs.nixlore.dev>
References: <273965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273965#issuecomment-1969981409
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and working on Sway v1.8.1. 

Fails with VAAPI errors with DisplayLink patched sway, presumably because it fiddles with the renderer.
