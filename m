From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.h5py-mpi
Date: Mon, 04 Nov 2024 12:28:17 +0000
Message-ID: <353624.c2454589744@nixpkgs.nixlore.dev>
In-Reply-To: <353624@nixpkgs.nixlore.dev>
References: <353624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353624#issuecomment-2454589744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `re.match` issue is an upstream issue, but not really harmful. The fix was easy https://github.com/NixOS/nixpkgs/pull/353635 .
