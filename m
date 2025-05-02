From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: support "all" for extraLocales
Date: Fri, 02 May 2025 20:32:37 +0000
Message-ID: <403567.c2848069167@nixpkgs.nixlore.dev>
In-Reply-To: <403567@nixpkgs.nixlore.dev>
References: <403567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403567#issuecomment-2848069167
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying with https://github.com/MithicSpirit/nixpkgs/commit/4703597d35e6f5938402c2c1f394c9cc4768e21f. Builds with my previous config (`supportedLocales = ["all"]`), as well as `extraLocales = "all"`, but not `supportedLocales = "all"` (which is behaving correctly imo).
