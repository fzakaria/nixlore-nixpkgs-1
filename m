From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Wed, 13 Dec 2023 16:10:50 +0000
Message-ID: <273810.r1780003748@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#pullrequestreview-1780003748
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use ``wine64Packages.stagingFull`` since Roblox is 64 bit.
