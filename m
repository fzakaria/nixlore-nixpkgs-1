From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix running NixOS tests on darwin
Date: Fri, 09 May 2025 17:34:44 +0000
Message-ID: <405599.c2867389644@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599#issuecomment-2867389644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the `darwin`-only definition back into the `runTest` default, which I didn't expect to be a feasible solution given the recent observations, but it seems that the `testing/meta.nix` solution doesn't have a certain flaw that the `addMetaAttrs` solution did. The `addMetaAttrs` call looks good on the face of it &ndash; I haven't got to the bottom of that, but I'm mostly just glad it works now.
