From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: switch to overrideSDK
Date: Sat, 28 Oct 2023 15:57:24 +0000
Message-ID: <263878.c1783856523@nixpkgs.nixlore.dev>
In-Reply-To: <263878@nixpkgs.nixlore.dev>
References: <263878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263878#issuecomment-1783856523
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emmm, `qt5.qttranslations` does not evaluate now.

I’ve looked at this a bit, but I won’t have time to look at it in depth until later today. The `nativeBuildInputs` thing is odd because `overrideSDK` doesn’t touch it.

(I’ll run ofborg’s `outPath.nix` before I push any updates, so this should be the last eval error from this PR.)
