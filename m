From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/repart-image: pass partition attrs to builder instead of JSON file
Date: Mon, 30 Sep 2024 20:10:20 +0000
Message-ID: <345524.c2384059001@nixpkgs.nixlore.dev>
In-Reply-To: <345524@nixpkgs.nixlore.dev>
References: <345524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345524#issuecomment-2384059001
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we are it, can we sed also the TBD in the repart-output.json by the actual roothash?

Good idea. I'll try to do it with jq to match the uuids
