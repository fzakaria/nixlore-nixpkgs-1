From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Tue, 15 Apr 2025 07:54:55 +0000
Message-ID: <395063.c2804158714@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2804158714
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The API has not really changed in gupnp-igd 1.6, it is just the switch to libsoup 3. So farstream itself will build when we switch both libnice and gupnp-igd to libsoup_3 at the same time. Only packages that use `farstream` and `libsoup_2_4` (e.g. telepathy) will fail at runtime.
> 
> Could you please make a report of what depends on `libsoup_2_4` and `libsoup_3` in this `libsoup-updates` after this?

Can do - now or after this is merged into `libsoup-updates` ?
