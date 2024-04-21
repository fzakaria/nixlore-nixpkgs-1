From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages/kweather: add `python` to `extraBuildInputs`
Date: Sun, 21 Apr 2024 08:22:09 +0000
Message-ID: <305690.c2067956106@nixpkgs.nixlore.dev>
In-Reply-To: <305690@nixpkgs.nixlore.dev>
References: <305690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305690#issuecomment-2067956106
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't that increase closure size for everything that depends on it tho? Even stuff that doesn't require python3?
