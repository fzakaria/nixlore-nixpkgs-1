From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sat, 03 May 2025 01:51:11 +0000
Message-ID: <403091.c2848357639@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2848357639
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's weird is that if I run the tests outside of the builder, it works fine. The difference is that it detects my GPU outside of the builder, whereas it only uses my CPU in the builder.
