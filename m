From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Fri, 20 Jun 2025 08:09:52 +0000
Message-ID: <418299.r2944924193@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#pullrequestreview-2944924193
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi welcome to nixpkgs, and congrats on your first package contribution!

Thanks for adhering to the contribution guidelines with respect to formatting
and so forth.

However there are a few issues before this package can be added:

1. The package does not build `nix-build -A claude-code-usage-monitor`

[rvjgdvxmdd0m8aqnxpy0azp0p7jf97pm-ccusage-deps-v13.0.1.drv.log](https://github.com/user-attachments/files/20832783/rvjgdvxmdd0m8aqnxpy0azp0p7jf97pm-ccusage-deps-v13.0.1.drv.log)

2. [`ccusage`](https://www.npmjs.com/package/ccusage) should be submitted as a separate package and then consumed by this package. You can add that package as a commit in this PR, but it must be a standalone commit.

3. As @acid-bong states, the PR title should have the same name as the most signififcant commit in the PR

4. Please do not leave comments in from the AI tools like on line 12 of your patch, those are extra noise and not necessary.


Let me know if you have any questions.
