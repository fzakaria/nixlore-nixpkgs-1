From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Fri, 16 May 2025 21:31:55 +0000
Message-ID: <406825.c2887711424@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2887711424
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want to backport to both 24.11 and 25.05 since we'll still be supporting/running CI on 24.11 for a month.

Yes, as outlined in the linked PR, the idea is to chain those backports. "Backporting the 25.05 PR to 24.11". So we only need the 25.05 label here.
