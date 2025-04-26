From: "M-MAD-Official" <M-MAD-Official@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding package `slimjet`
Date: Sat, 26 Apr 2025 23:22:29 +0000
Message-ID: <402060.c2832743635@nixpkgs.nixlore.dev>
In-Reply-To: <402060@nixpkgs.nixlore.dev>
References: <402060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402060#issuecomment-2832743635
X-GitHub-Login: M-MAD-Official
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all for your time and feedback! I now understand that nixpkgs changes rapidly and is frequently restructured.

I also understand your concerns regarding security and quality. However, I would like to address a few points:
1. Slimjet is not unmaintained, while it receives updates more slowly than some other projects, this is common for smaller downstream projects that struggle to keep pace with the rapid development of upstream projects maintained by larger teams at bigger corporations/institutions.
2. I agree that users should be aware of potential security risks. I can resubmit the package definition, marking it as `insecure` to alert users before installation. nixpkgs already contains other packages with outdated libraries and dependencies (such as Electron) that are similarly flagged.
3. I appreciate your efforts to prevent nixpkgs from becoming a graveyard of abandoned, unmaintained packages and to ensure users have access to safe, high-quality software. I don't believe this particular package is inherently harmful, and I am committed to maintaining it, as I use it myself. While I can, of course, maintain it for my own use, I wanted to contribute this software to nixpkgs to make it a more comprehensive software repository.

I'm happy to discuss these points further and address any remaining concerns. I'm also open to suggestions on how to improve the package definition to better meet nixpkgs standards. Thank you again for your consideration.
