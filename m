From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Tue, 19 Dec 2023 22:52:25 +0000
Message-ID: <275445.c1863582531@nixpkgs.nixlore.dev>
In-Reply-To: <275445@nixpkgs.nixlore.dev>
References: <275445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275445#issuecomment-1863582531
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @delroth for calling this out.

I personally think that any risk of breaking eval on stable is unacceptable. Therefore, only the other commit should be backported. I think that you can just force-push the correct thing onto this branch, otherwise simply re-open a PR.
