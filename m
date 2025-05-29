From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 21:19:56 +0000
Message-ID: <411881.c2920614940@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920614940
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this might be the best solution for the unstable branch, though i am not quite sure for the stable branches (24.11, 25.05). When i last looked there was a difference of at least 149 commits. Since the next release is 1.8 we may expect breaking changes.

We *can* backport breaking changes if they are security-relevant. That isn't the issue here.
