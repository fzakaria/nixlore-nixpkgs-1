From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: add config validation
Date: Sat, 25 Jan 2025 19:35:44 +0000
Message-ID: <376759.c2614076377@nixpkgs.nixlore.dev>
In-Reply-To: <376759@nixpkgs.nixlore.dev>
References: <376759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376759#issuecomment-2614076377
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked PR does something else in the end, and your way to address the issue seems better.

The trick is that I do not use NixOS, so the probability I will remember about a module-only PR that has a question towards someone who does use NixOS and commented before … that probability can be approximated as zero. 

I think NixOS tests have unreasonable overhead and not using NixOS I do stupid mistakes in them so I never have patience to make them pass. I will gladly review any contributed tests and merge them if they look reasonable and happen to run on ofborg or something.

(Can we have lower-overhead tests? Technically yes, but that needs careful requirement-writing to find a balance between functionality duplication with NixOS tests and not using a test setup with 10× overhead)

(Squid obviously has yet another problem where I use it in a way where all of its DoS or reverse-proxy-mode CVEs are irrelevant, but I also agree that those known vulnerabilities are relevant to some possible setups, so it needs a manual opt-in to build)
