From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsm-client: update and migrate to by-name and finalAttrs
Date: Wed, 10 Jul 2024 16:59:54 +0000
Message-ID: <320277.c2221026915@nixpkgs.nixlore.dev>
In-Reply-To: <320277@nixpkgs.nixlore.dev>
References: <320277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320277#issuecomment-2221026915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages built:

- tsm-client
- tsm-client-withGui

`passthru.test` also builds

---
> Your PR will be mire likely to be merged if commits are squashed.

Depends on the committer, I however do prefer the separate commits. Committers also have the option to squash to a single commit in the github ui during merge
