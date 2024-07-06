From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeberg-cli: change owner
Date: Sat, 06 Jul 2024 20:00:21 +0000
Message-ID: <325087.r2161601678@nixpkgs.nixlore.dev>
In-Reply-To: <325087@nixpkgs.nixlore.dev>
References: <325087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325087#pullrequestreview-2161601678
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `meta.homepage` value needs to change as well.

BTW, adding

> https://codeberg.org/RobWalt/codeberg-cli now redirects to https://codeberg.org/Aviac/codeberg-cli

to the pull request description would vastly shorten the amount of time reviewers need to verify this change.

The [XZ Utils backdoor](https://arstechnica.com/security/2024/04/what-we-know-about-the-xz-utils-backdoor-that-almost-infected-the-world) incident three months ago reminds us to pay extra attention during open-source code review against supply chain attacks.
