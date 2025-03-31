From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] go_1_22/buildGo122Module: remove
Date: Mon, 31 Mar 2025 18:26:05 +0000
Message-ID: <394017.c2767058963@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017#issuecomment-2767058963
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`peroxide` upstream has an open issue since October about being broken with Go 1.23: https://github.com/ljanyst/peroxide/issues/27
The repo has had no commits in approx. 3 years, so it seems abandoned.  I'm going to remove it from nixpkgs.
