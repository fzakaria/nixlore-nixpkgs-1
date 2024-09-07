From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: 1.10.4 -> 1.10.5
Date: Sat, 07 Sep 2024 07:54:58 +0000
Message-ID: <339181.c2335108971@nixpkgs.nixlore.dev>
In-Reply-To: <339181@nixpkgs.nixlore.dev>
References: <339181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339181#issuecomment-2335108971
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-7256 and CVE-2024-8006 (only impacts when libpcap is built with `withRemote = true`).
