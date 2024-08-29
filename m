From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 15:59:10 +0000
Message-ID: <336454.c2318228523@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2318228523
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another point to consider is that we often jump more than one upstream release in one update of Nixpkgs. The only possible way to accurately represent that (and unstable versions for that matter) in `meta.changelog` would be to provide a link to a VCS log between the versions and that's just an unreasonable amount of effort for very little gain.

I don't think we should spend any significant time attempting to show this info to users. A link to the general upstream changelog is plenty as the user can reasonably be expected to find the relevant changes themselves on that page and even that only exists for convenience.

In any case, do not go around asking people to change to one or the other. This is not what PR authors should be spending any amount of energy on. (And I don't think we should spend significant time discussing this either.)
