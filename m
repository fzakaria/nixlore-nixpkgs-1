From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] sngrep: add patch for CVE-2024-3119 & CVE-2024-3120
Date: Mon, 29 Apr 2024 20:07:09 +0000
Message-ID: <307212.r2029494196@nixpkgs.nixlore.dev>
In-Reply-To: <307212@nixpkgs.nixlore.dev>
References: <307212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307212#pullrequestreview-2029494196
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64 Linux, I have been able to process a PCAP file with some SIP flows.

Result of `nixpkgs-review pr 307212` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- sngrep

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
