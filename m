From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 22:52:19 +0000
Message-ID: <417435.rc2172957124@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172957124
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/openthread-border-router-setup.exp b/nixos/modules/services/home-automation/openthread-border-router/openthread-border-router-setup.exp
> @@ -0,0 +1,82 @@
> +proc expect_line {line} {

if you wanted to make this a bash script, `ot-ctl` can also take commands as command line arguments - e.g. `ot-ctl dataset init new` without needing to read back
