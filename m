From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R: 4.3.3 -> 4.4.0
Date: Mon, 29 Apr 2024 17:18:16 +0000
Message-ID: <306933.c2083255166@nixpkgs.nixlore.dev>
In-Reply-To: <306933@nixpkgs.nixlore.dev>
References: <306933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306933#issuecomment-2083255166
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flagging as security related, according to https://hiddenlayer.com/research/r-bitrary-code-execution/ this upgrade should contain the fix for [CVE-2024-27322](https://github.com/advisories/GHSA-82x4-8q4x-2qxv).

Thanks, if I understand correctly version 4.4.0 has been patched:

>Given the widespread usage of R and the readRDS function, the implications of this are far-reaching. Having followed our responsible disclosure process, we have worked closely with the team at R who have worked quickly to patch this vulnerability within the most recent release – R v4.4.0.
