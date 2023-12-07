From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] bazel_6: fix: make patched bash a native binary
Date: Thu, 07 Dec 2023 13:05:18 +0000
Message-ID: <272676.c1845311433@nixpkgs.nixlore.dev>
In-Reply-To: <272676@nixpkgs.nixlore.dev>
References: <272676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272676#issuecomment-1845311433
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully, this should be the missing piece for making bazel_6 build on darwin for release-23.11, see https://github.com/NixOS/nixpkgs/pull/27116
