From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Fri, 25 Oct 2024 17:26:55 +0000
Message-ID: <320264.r2395944157@nixpkgs.nixlore.dev>
In-Reply-To: <320264@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#pullrequestreview-2395944157
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ideally we don't want to change the signature in backwards-incompatible ways if we can help it, so this is a preferable set of changes instead.

I'm willing to hear a counterpoint to why this wouldnt be useful to do, or why we should in fact break the signature, in which case you may not need to do these changes, I'm just recommending what by-name standards say (see `pkgs/by-name/README`)
