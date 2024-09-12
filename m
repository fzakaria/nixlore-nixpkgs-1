From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add option typesHashMaxSize
Date: Thu, 12 Sep 2024 19:20:44 +0000
Message-ID: <341072.r2301228743@nixpkgs.nixlore.dev>
In-Reply-To: <341072@nixpkgs.nixlore.dev>
References: <341072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341072#pullrequestreview-2301228743
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, i leave it to code-owner to decide if the `typesHashMaxSize` limit should be this tight, and whether the `types_hash` test should be a (i assume) release blocker.

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
