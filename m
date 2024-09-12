From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Thu, 12 Sep 2024 21:12:31 +0000
Message-ID: <308097.c2347252704@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2347252704
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, just fixed an issue with it not finding `libvulkan.so.1`

Edits: it's also failing to find `libnvtegrahv.so` which is has probably something to do with the NVIDIA issues, but I have no idea where to find that one.
