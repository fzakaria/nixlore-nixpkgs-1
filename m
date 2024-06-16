From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: export GST_PLUGIN_SYSTEM_PATH_1_0
Date: Sun, 16 Jun 2024 22:19:51 +0000
Message-ID: <316016.c2171910451@nixpkgs.nixlore.dev>
In-Reply-To: <316016@nixpkgs.nixlore.dev>
References: <316016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316016#issuecomment-2171910451
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging the maintainers of `steam` (@jagajaga, @jonringer), `lutris` (@Madouura), and `bottles` (@psydvl, @SCOTT-HAMILTON) for review. This fix is important, as these packages (along with `heroic`, who's maintainer already approved this change) are actively affected by https://github.com/NixOS/nixpkgs/issues/311004 in 24.05 and unstable right now.
