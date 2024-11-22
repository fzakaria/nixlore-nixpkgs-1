From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scx: 1.0.5 -> 1.0.6; build all rust subpackages together
Date: Fri, 22 Nov 2024 19:34:36 +0000
Message-ID: <358154.c2494645693@nixpkgs.nixlore.dev>
In-Reply-To: <358154@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154#issuecomment-2494645693
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, can't fix the aarch64 build, it's not fully supported by upstream IIRC.

Ok, let's add it to `badPlatforms` then I guess.
