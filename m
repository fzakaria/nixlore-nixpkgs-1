From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Fri, 28 Mar 2025 21:16:16 +0000
Message-ID: <390624.c2762540788@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#issuecomment-2762540788
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird. #393738 which has similar changes has that CI job passing just fine.

My initial thought was that the identifiers were added to the wrong `redirects.json`, but that isn't the case (even if it was, the error would then complain about orphan identifiers).

Since this was tested locally and built fine, I'd say another rebase would be worth the try to kick the CI (primarily because #393738 is green).

(sorry for not seeing the ping earlier -- GH notifications have a lot of noise now since the codeowners change)
