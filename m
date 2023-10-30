From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Mon, 30 Oct 2023 20:23:23 +0000
Message-ID: <264226.c1785977225@nixpkgs.nixlore.dev>
In-Reply-To: <264226@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#issuecomment-1785977225
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you point to how you identified the CVEs' corresponding patches?

Honestly, these are just the CVEs listed in [that comment](https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1768177356).  There might be more.

Currently, HylaFAX+ author Lee Howard [expects vulnerabilities in dropped executables to be irrelevant to HylaFAX+](https://www.asmail.be/msg0054917226.html).  However, that certainly can not account for vulnerabilities discovered in the future.

I updated the branch to include a corresponding `knownVulnerabilities` entry.  That should allow HylaFAX+ (and other possible `libtiff_4_5`) users to make an informed decision about using it.
