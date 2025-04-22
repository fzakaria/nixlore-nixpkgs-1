From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 05:51:13 +0000
Message-ID: <374771.c2820143119@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2820143119
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if this is because of the hwdata package. will try and remove cached data and rebuild later today.

This test used to fail when `hwdata` was not up-to-date, but the current nixpkgs version should be fine.
