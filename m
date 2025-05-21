From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: configurable extra Python packages
Date: Wed, 21 May 2025 21:46:18 +0000
Message-ID: <409560.c2899321791@nixpkgs.nixlore.dev>
In-Reply-To: <409560@nixpkgs.nixlore.dev>
References: <409560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409560#issuecomment-2899321791
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also consider adding a plugins option to the derivation instead of this, WDYT?

Plugins I've seen so far involve:
- adding any necessary Python dependencies
- an extra step in `postUnpack` to link the appropriate Python script / directory into `source/klippy/extras`
