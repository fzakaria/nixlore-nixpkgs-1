From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 21:08:06 +0000
Message-ID: <411881.c2920587508@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920587508
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i dont think it is necessary to replace jq completely, however it makes sense to apply the patches (once available) and backport them as well.

just moving to another tool is not the way to go IMHO and comes with other issues, for example: what will happen once the other tools get unmaintained as they are supported by 1-2 persons? issues will get fixed, its just about that they don't want to release right now (which i dont understand). There are so many examples where people do `curl mysite.com/json | jq ....`

https://github.com/advisories/GHSA-8mxc-vqrq-gcm8 / Feb 26
https://github.com/jqlang/jq/commit/a09a4dfd55e6c24d04b35062ccfe4509748b1dd3 / Mar 4
