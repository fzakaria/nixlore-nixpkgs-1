From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 17:00:01 +0000
Message-ID: <403091.c2849314441@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849314441
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build new pocl on two different machine

1. amd ryzen5 1400 with sse sse2 avx avx2
2. Intel(R) Xeon(R) CPU E5-2696 v2 with sse sse2 avx

both generate same nar hash
sha256-5kzpZL6IZXoOYrUvbPJlYVK7tE2yKXKDwxmtiioS+CA=
@TomaSajt  can you valid this hash on your machine

However, this pr disable pocl with runtime detection of the cpu architecture.
