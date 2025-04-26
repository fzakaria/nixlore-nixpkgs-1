From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libapparmor: fix cross
Date: Sat, 26 Apr 2025 14:00:09 +0000
Message-ID: <401980.c2832224644@nixpkgs.nixlore.dev>
In-Reply-To: <401980@nixpkgs.nixlore.dev>
References: <401980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401980#issuecomment-2832224644
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently this blocks cross dbus and systemd, which might be bad enough to warrant putting it in staging-next. Though it would lose builds on systemd and dbus.
