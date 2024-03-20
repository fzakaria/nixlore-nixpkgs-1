From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-heif: disable time based decode test
Date: Wed, 20 Mar 2024 18:47:52 +0000
Message-ID: <297382.c2010352186@nixpkgs.nixlore.dev>
In-Reply-To: <297382@nixpkgs.nixlore.dev>
References: <297382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297382#issuecomment-2010352186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.pillow-heif python311Packages.pillow-heif.passthru.tests python312Packages.pillow-heif python312Packages.pillow-heif.passthru.tests
