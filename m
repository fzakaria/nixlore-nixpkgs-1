From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: avoid qt&kde dev dependencies when build with kdeIntegration
Date: Sun, 23 Nov 2025 21:26:54 +0000
Message-ID: <338498.c3568352714@nixpkgs.nixlore.dev>
In-Reply-To: <338498@nixpkgs.nixlore.dev>
References: <338498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338498#issuecomment-3568352714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have that extra https://github.com/LibreOffice/core/blob/02b0772b31fe83f8dc5c6f196a82aea77a8db34f/configure.ac#L14252 and the same check https://github.com/LibreOffice/core/blob/02b0772b31fe83f8dc5c6f196a82aea77a8db34f/configure.ac#L14264-L14270
