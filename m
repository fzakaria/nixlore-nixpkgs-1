From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hvplot 0.10.0
Date: Sun, 13 Oct 2024 14:09:33 +0000
Message-ID: <340231.c2408994831@nixpkgs.nixlore.dev>
In-Reply-To: <340231@nixpkgs.nixlore.dev>
References: <340231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340231#issuecomment-2408994831
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hvplot requires pyct, which does not support Python 3.12. You can instead use `python310Packages.hvplot`, which will use Python 3.10.
