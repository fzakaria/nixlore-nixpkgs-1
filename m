From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opsdroid: 0.30.0 -> 0.31.0
Date: Fri, 11 Sep 2026 16:50:43 +0000
Message-ID: <559242.c5637758986@nixpkgs.nixlore.dev>
In-Reply-To: <559242@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242#issuecomment-5637758986
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911165043.kxodLwdZ0SkIvoHGn4tFyvvX7c__Rpv_ouUXPVkoYJo@z>

Well `pythonPackages.webexteamssdk` is currently broken due to `pythonPackages.future` not working with python `3.13` plus.
https://github.com/NixOS/nixpkgs/blob/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe/pkgs/development/python-modules/future/default.nix#L16-L17
