From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] Backport 339264 to release 24.05
Date: Fri, 06 Sep 2024 10:38:23 +0000
Message-ID: <340037.c2333774420@nixpkgs.nixlore.dev>
In-Reply-To: <340037@nixpkgs.nixlore.dev>
References: <340037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340037#issuecomment-2333774420
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry picks checker fails probably because I made some manual changes:

- Do not set the `k3s` alias to `k3s_1_31` on stable
- Remove `images-versions.json` as the builder on stable can't handle it
