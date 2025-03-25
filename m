From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 17:43:29 +0000
Message-ID: <393130.c2752061659@nixpkgs.nixlore.dev>
In-Reply-To: <393130@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130#issuecomment-2752061659
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.filesInstalledToEtc` should probably be sorted, so it's easier to compare with a `find result/etc` output, but that can be left to a followup.
