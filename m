From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python311Packages.ratarmountcore: 0.6.0 -> 0.6.3
Date: Thu, 07 Mar 2024 09:33:36 +0000
Message-ID: <293224.c1983096272@nixpkgs.nixlore.dev>
In-Reply-To: <293224@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224#issuecomment-1983096272
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * python312Packages.ratarmountcore

`indexed_zstd` did not built with Python 3.12 because it bundled the Cython sources instead of generating them. Should be fixed now.
