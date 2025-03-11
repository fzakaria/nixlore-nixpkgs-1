From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.fontbakery: fix build
Date: Tue, 11 Mar 2025 10:08:53 +0000
Message-ID: <388876.r2673746119@nixpkgs.nixlore.dev>
In-Reply-To: <388876@nixpkgs.nixlore.dev>
References: <388876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388876#pullrequestreview-2673746119
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like the package tests are still failing:

```
fontbakery: error: argument command: invalid choice: 'check-ufo'
```

Seems upstream got rid of this command. It might be enough to change it to `check-universal`. Would you like to fix that in this PR?

Reviewed-by: danc86 <danc86@users.noreply.github.com>
