From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: fix static build
Date: Mon, 13 Jan 2025 07:08:31 +0000
Message-ID: <372600.c2586349097@nixpkgs.nixlore.dev>
In-Reply-To: <372600@nixpkgs.nixlore.dev>
References: <372600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372600#issuecomment-2586349097
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you have a local nixpkgs clone, the easiest method is to:

1. check out whichever branch you usually use (for system builds etc.)
2. cherry-pick this change there
