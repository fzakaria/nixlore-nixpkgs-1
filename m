From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add systemd units to the right location
Date: Tue, 15 Oct 2024 00:36:08 +0000
Message-ID: <348368.c2412589266@nixpkgs.nixlore.dev>
In-Reply-To: <348368@nixpkgs.nixlore.dev>
References: <348368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348368#issuecomment-2412589266
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the benefit is that the units are in the place where most NixOS code expects them (under lib).
