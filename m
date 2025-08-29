From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pybind11: 2.13.6 -> 3.0.0
Date: Fri, 29 Aug 2025 08:36:38 +0000
Message-ID: <419220.c3236214869@nixpkgs.nixlore.dev>
In-Reply-To: <419220@nixpkgs.nixlore.dev>
References: <419220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419220#issuecomment-3236214869
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #438171 to introduce `pybind11_3`, as an alternative to `pybind11_2` which would remain the default version.
We could then handle the global migration to `pybind11_3` in a second time.
