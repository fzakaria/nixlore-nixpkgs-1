From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 11:00:06 +0000
Message-ID: <403091.c2849145670@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849145670
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr also break python3Packages.devito which depends on codepy < 2025.
I will drop the commit upgrading codepy version for now.
