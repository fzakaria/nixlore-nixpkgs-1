From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-beam: 2.61.0 -> 2.62.0
Date: Wed, 05 Feb 2025 23:00:37 +0000
Message-ID: <379201.r2597176461@nixpkgs.nixlore.dev>
In-Reply-To: <379201@nixpkgs.nixlore.dev>
References: <379201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379201#pullrequestreview-2597176461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also,
- Remove `with lib;` in `meta`
- `propagatedBuildInputs` -> `dependencies`.
