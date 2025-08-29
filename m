From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pybind11: 2.13.6 -> 3.0.0
Date: Fri, 29 Aug 2025 18:55:50 +0000
Message-ID: <419220.c3237930174@nixpkgs.nixlore.dev>
In-Reply-To: <419220@nixpkgs.nixlore.dev>
References: <419220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419220#issuecomment-3237930174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Opened #438171 to introduce `pybind11_3`, as an alternative to `pybind11_2` which would remain the default version. We could then handle the global migration to `pybind11_3` in a second time.

Do we actually know of any packages that don't build with pybind11 v3, and not just because they pin the version?
