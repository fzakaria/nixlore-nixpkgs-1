From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psutil: use placeholder "out" instead of $out
Date: Thu, 14 Nov 2024 07:08:03 +0000
Message-ID: <354785.c2475576260@nixpkgs.nixlore.dev>
In-Reply-To: <354785@nixpkgs.nixlore.dev>
References: <354785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354785#issuecomment-2475576260
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won’t make 24.11, by the way, but I assume that the changes that would break this would only land in 25.05 anyway.

Yeah, absolutely - this is just preparing the mid-term effort of "structuredAttrs by default".
