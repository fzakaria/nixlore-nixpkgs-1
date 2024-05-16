From: "nmittler" <nmittler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 22:22:47 +0000
Message-ID: <312273.c2116301948@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116301948
X-GitHub-Login: nmittler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated `vendorHash = lib.fakeHash;` to determine what the value should be (as indicated in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md).
