From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prometheus-client: ignore tests that fail in darwin sandbox
Date: Tue, 14 Jan 2025 17:51:14 +0000
Message-ID: <370974.c2590714150@nixpkgs.nixlore.dev>
In-Reply-To: <370974@nixpkgs.nixlore.dev>
References: <370974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370974#issuecomment-2590714150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try if ``__darwinAllowLocalNetworking = true;`` would fix this?
