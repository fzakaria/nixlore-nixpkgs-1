From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [24.11] electron{-source,-bin,-chromedriver}: updates
Date: Tue, 22 Apr 2025 15:07:34 +0000
Message-ID: <400842.c2821643455@nixpkgs.nixlore.dev>
In-Reply-To: <400842@nixpkgs.nixlore.dev>
References: <400842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400842#issuecomment-2821643455
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... they all fail in unpackPhase because "no space left on device" but that's just not true? Does the build environment have a storage limit set which I need to raise?
