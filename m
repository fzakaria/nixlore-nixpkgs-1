From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdal: 3.9.3 -> 3.10.0
Date: Thu, 28 Nov 2024 11:58:07 +0000
Message-ID: <355220.c2505950074@nixpkgs.nixlore.dev>
In-Reply-To: <355220@nixpkgs.nixlore.dev>
References: <355220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355220#issuecomment-2505950074
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think we should just mark `rio-tiler` broken for now, or is it too important? I’m not sure where to start debugging the segfaulting test.

rio-tiler is quite important, but I think we can just submit bug report upstream.
