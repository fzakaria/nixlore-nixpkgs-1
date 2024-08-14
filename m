From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Wed, 14 Aug 2024 21:15:02 +0000
Message-ID: <334638.c2289917658@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2289917658
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the issues described by soatok are practically exploitable. We definitely should not disable libolm support, as having no encryption is *way* worse than having "vulnerabilities" that cannot be exploited.
