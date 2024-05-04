From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.fpdf2
Date: Sat, 04 May 2024 04:53:34 +0000
Message-ID: <308941.c2094011398@nixpkgs.nixlore.dev>
In-Reply-To: <308941@nixpkgs.nixlore.dev>
References: <308941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308941#issuecomment-2094011398
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last error is related to the `python3Packages.fonttools` upgrade. Reverting the last version bump fixes that test.

See https://github.com/py-pdf/fpdf2/issues/899
