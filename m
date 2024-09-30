From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/repart-image: pass partition attrs to builder instead of JSON file
Date: Mon, 30 Sep 2024 14:52:38 +0000
Message-ID: <345524.c2383437580@nixpkgs.nixlore.dev>
In-Reply-To: <345524@nixpkgs.nixlore.dev>
References: <345524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345524#issuecomment-2383437580
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to go with `passAsFile` for `partitionsJSON` instead, but that seems to work differently with structuredAttrs enabled(?)
