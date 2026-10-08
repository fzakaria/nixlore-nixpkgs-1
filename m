From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Thu, 08 Oct 2026 22:12:44 +0000
Message-ID: <415886.r5463473654@nixpkgs.nixlore.dev>
In-Reply-To: <415886@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886#pullrequestreview-5463473654
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.geojson-pydantic` build on `x86_64-linux`
- Verified that creating a few Pydantic models using the `geojson_pydantic` Python module works with both `python3{13,14}Packages.geojson-pydantic` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
