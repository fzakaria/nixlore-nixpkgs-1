From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pytensor
Date: Wed, 16 Oct 2024 12:13:00 +0000
Message-ID: <327140.c2416645316@nixpkgs.nixlore.dev>
In-Reply-To: <327140@nixpkgs.nixlore.dev>
References: <327140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327140#issuecomment-2416645316
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message `error: tensorflow-2.13.0 not supported for interpreter python3.12` suggest that you should instead use e.g. `python310Packages.pytensor`, at least until tensorflow is updated for Python 3.12.
