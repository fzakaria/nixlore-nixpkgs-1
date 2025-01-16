From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort-cli: init at 2.0.2
Date: Thu, 16 Jan 2025 12:30:23 +0000
Message-ID: <374206.r2555825203@nixpkgs.nixlore.dev>
In-Reply-To: <374206@nixpkgs.nixlore.dev>
References: <374206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374206#pullrequestreview-2555825203
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

looks good so far!
i left 2 suggestions:
- missing hooks in checkPhase
- `with lib;` usage in meta
