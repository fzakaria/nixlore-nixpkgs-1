From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "srcOnly: reflink if possible and preserve attributes"
Date: Mon, 27 May 2024 00:14:35 +0000
Message-ID: <314973.c2132447887@nixpkgs.nixlore.dev>
In-Reply-To: <314973@nixpkgs.nixlore.dev>
References: <314973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314973#issuecomment-2132447887
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @vcunat I've cancelled the builds of the [affected eval](https://hydra.nixos.org/eval/1806564) and scheduled a new one.

Sorry about this. ~~I'll clean up on release-24.05 next~~ I'll adjust the open backport PR and then resubmit this change to staging.
