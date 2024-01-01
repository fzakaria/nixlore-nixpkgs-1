From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: 4.96.2 -> 4.97.1
Date: Mon, 01 Jan 2024 22:28:04 +0000
Message-ID: <266312.c1873505925@nixpkgs.nixlore.dev>
In-Reply-To: <266312@nixpkgs.nixlore.dev>
References: <266312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266312#issuecomment-1873505925
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.97.1 has been released to fix [CVE-2023-51766](https://github.com/advisories/GHSA-w6ww-869j-cgm6). https://www.openwall.com/lists/oss-security/2023/12/29/2 This will also need a backport to the stable channel.

I don't think this needs to be backported:
> Version(s): all up to 4.97 inclusive
