From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: make sddm a separate output
Date: Sat, 28 Oct 2023 14:28:00 +0000
Message-ID: <263855.c1783829495@nixpkgs.nixlore.dev>
In-Reply-To: <263855@nixpkgs.nixlore.dev>
References: <263855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263855#issuecomment-1783829495
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is very good, but I think it needs some kind of standarization. That way all SDDM themes can be exported to the sddm output and if sddm is enabled it can add this output to `environment.extraOutputsToInstall`. This same approach could also be done in icon packs and other theming stuff.

I think `theme_sddm` is a better name tho, it's a little less ambiguous.
