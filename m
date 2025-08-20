From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Wed, 20 Aug 2025 15:05:20 +0000
Message-ID: <345590.c3206800642@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-3206800642
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am seeing the same solution for other Qt6 apps as well, wondering if this is a common problem, e.g., [ahrm/sioyek#1283](https://github.com/ahrm/sioyek/issues/1283)

It's most likely still just an issue with Nvidia. The issue with Orca Slicer and most likely the issue you linked doesn't happen with MESA drivers under AMD or Intel.
Using Zink forces the app to use the ZINK Mesa layer instead of directly using the Nvidia driver.
