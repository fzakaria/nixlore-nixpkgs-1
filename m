From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.graphite-web
Date: Sat, 19 Oct 2024 15:16:55 +0000
Message-ID: <349435.c2423948252@nixpkgs.nixlore.dev>
In-Reply-To: <349435@nixpkgs.nixlore.dev>
References: <349435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349435#issuecomment-2423948252
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't had a release since 2022. Since then they have added support for newer Django and python. I tried to update our package by pulling in the correct patches but tired of the whack o 'mole. Hopefully someone with more stamina will give it a shot or maybe we can convince upstream to cut another release.
