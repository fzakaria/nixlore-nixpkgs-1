From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.afdko (with utf8cpp 4.0.4+)
Date: Fri, 19 Jan 2024 11:48:44 +0000
Message-ID: <278546.c1900269865@nixpkgs.nixlore.dev>
In-Reply-To: <278546@nixpkgs.nixlore.dev>
References: <278546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278546#issuecomment-1900269865
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> test which needed the year to be 2023?

Yeah looks like they were checking copyright year for some test...

It seems the fix for not checking that anymore was included in https://github.com/adobe-type-tools/afdko/pull/1730 so it might just need to be bumped to afdko 4.0.1 to fix the issue for good
