From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: 4.96.2 -> 4.97.1
Date: Mon, 01 Jan 2024 23:02:36 +0000
Message-ID: <266312.c1873515990@nixpkgs.nixlore.dev>
In-Reply-To: <266312@nixpkgs.nixlore.dev>
References: <266312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266312#issuecomment-1873515990
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quoting Arthur (2024-01-01 23:28:17)
> I don't think this needs to be backported: > Version(s): all up to 4.97 inclusive
> I believe this means all previous versions are impacted, including the one on the stable channel. The other advisory is clearer:
> Exim before 4.97.1 allows SMTP smuggling in certain PIPELINING/CHUNKING configuration
> https://nvd.nist.gov/vuln/detail/CVE-2023-51766

Oh, sorry!
