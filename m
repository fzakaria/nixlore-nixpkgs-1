From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotconf: 1.3 -> 1.4.1
Date: Mon, 13 May 2024 12:41:35 +0000
Message-ID: <309540.c2107474989@nixpkgs.nixlore.dev>
In-Reply-To: <309540@nixpkgs.nixlore.dev>
References: <309540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309540#issuecomment-2107474989
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other change in the 1.4.0 also fixes a buffer overflow (https://github.com/williamh/dotconf/commit/6382711e9b0060bbd0408df512e48b2ce9cdb3be). Looking at the whole diff the bump should be acceptable for a backport.


https://github.com/williamh/dotconf/compare/v1.3...v1.4.1
