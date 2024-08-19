From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.msal: 1.29.0 -> 1.30.0, python312Packages.msal-extensions: 1.1.0 -> 1.2.0
Date: Mon, 19 Aug 2024 08:16:05 +0000
Message-ID: <335225.r2244890485@nixpkgs.nixlore.dev>
In-Reply-To: <335225@nixpkgs.nixlore.dev>
References: <335225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335225#pullrequestreview-2244890485
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified the failing packages are all also failing on master (mostly caused by build failure of mupdf/fastapi dependency), so unrelated.

Explicitly tested functionality of azure-cli after update, works fine.

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
