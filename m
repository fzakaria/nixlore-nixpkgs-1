From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Mon, 04 Mar 2024 01:40:46 +0000
Message-ID: <289187.c1975505749@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1975505749
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the nightly build for https://github.com/NixOS/nixpkgs/pull/287846 there were still a few broken packages.

I fixed some of those build failures, but `migraphx`is still broken and there are still a few other things that I still need to do listed in the top comment.
