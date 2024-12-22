From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Sun, 22 Dec 2024 20:01:09 +0000
Message-ID: <365781.c2558578941@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2558578941
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We, the Nix Steering Committee, believe that Nixpkgs can accept the contribution of a PolyMC package, so long as whoever maintains that package abides by our [Code of Conduct] and [values] and there are no other reasons for rejection. This is the expectation for all Nixpkgs contributors across all packages, and we would not hold a PolyMC package to a different standard. 

We heard concerns from the Nix community that the PolyMC community has a reputation for open transphobia and homophobia within their project spaces. We believe those concerns are well-founded, and that sort of behavior would indeed violate our code of conduct's protections of gender identity and sexual orientation and our community's values of respect and civility. That behavior is not tolerated here, and would be grounds for corrective action, including losing maintainer privileges.

That said, upstream authors of packages are *not* automatically included in the Nix community just by virtue of their work being packaged in Nixpkgs. Our Code of Conduct obligates community members; violations of our Code of Conduct by upstream authors who are not community members do not automatically restrict Nixpkgs maintainers' work.

We also heard community concerns about potential security risks of packaging PolyMC, including; the sudden and drastic change in project leadership, and security risks common to any Minecraft launcher - e.g. executing unsigned remote code. In general, we cannot positively establish the security of anything packaged in Nixpkgs (see [License]). Specifically, the claims against PolyMC are only suspicions at this point, and mere suspicions do not warrant rejection. 

Signed:

- @Ericson2314
- @Gabriella439
- @jtojnar
- @roberth
- @tomberek
- @winterqt

Absent:

- @fpletz

[License]: https://github.com/NixOS/nixpkgs/blob/master/COPYING
[values]: https://github.com/NixOS/org/blob/main/doc/values.md
[Code of Conduct]: https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md
