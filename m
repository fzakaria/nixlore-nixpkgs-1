From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotnine: 0.13.6 -> 0.14.0; python312Packages.mizani: 0.12.2 -> 0.13.0
Date: Tue, 29 Oct 2024 14:13:05 +0000
Message-ID: <352084.c2444392531@nixpkgs.nixlore.dev>
In-Reply-To: <352084@nixpkgs.nixlore.dev>
References: <352084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352084#issuecomment-2444392531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on `darwin` are caused by `python3Packages.gdal` being broken and thus aren't regressions.
