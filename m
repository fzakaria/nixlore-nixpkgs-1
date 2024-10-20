From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] [Backport release-24.05] Update open-webui to 0.3.12
Date: Sun, 20 Oct 2024 03:48:26 +0000
Message-ID: <332915.c2424527410@nixpkgs.nixlore.dev>
In-Reply-To: <332915@nixpkgs.nixlore.dev>
References: <332915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332915#issuecomment-2424527410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a careful analysis with the help of @Artturin and @emilazy all backports but the one to open-webui seem to be allowed under the backport guidelines. We weren't able to judge the open-webui bump.
In the future please provide a rationale for why such backports are acceptable. Nixpkgs-review not showing any failures is not sufficient. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases.
