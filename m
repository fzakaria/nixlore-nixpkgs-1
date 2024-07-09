From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: pin to python 3.11
Date: Tue, 09 Jul 2024 12:33:24 +0000
Message-ID: <325731.c2217561652@nixpkgs.nixlore.dev>
In-Reply-To: <325731@nixpkgs.nixlore.dev>
References: <325731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325731#issuecomment-2217561652
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qgis-ltr still fails. But this is not due to the update of the python version but the update of gqgis-ltr to 3.34.8: https://hydra.nixos.org/job/nixpkgs/trunk/qgis-ltr.x86_64-linux. Thus unrelated to this PR.
