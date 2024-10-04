From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.instructor: 1.3.7 -> 1.5.0
Date: Fri, 04 Oct 2024 15:45:58 +0000
Message-ID: <346451.c2393992891@nixpkgs.nixlore.dev>
In-Reply-To: <346451@nixpkgs.nixlore.dev>
References: <346451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346451#issuecomment-2393992891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR also removes the (apparently unnecessary) `pytest-examples` dependency from `instructor`.
As such, this will highly reduce the number of rebuilds caused by `ruff` updates.
