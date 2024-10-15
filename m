From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Tue, 15 Oct 2024 02:26:26 +0000
Message-ID: <348417.c2412681888@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2412681888
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you think it's a flakyness bug I could run it again.

Build log shows the error is in python-pyqt6, not lenovo-legion. Maybe we should wait several hours or days for fixing on python-pyqt6 in current master, or we may run build test against current nixos-unstable?
