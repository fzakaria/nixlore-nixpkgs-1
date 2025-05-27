From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Tue, 27 May 2025 18:35:56 +0000
Message-ID: <409178.c2913553532@nixpkgs.nixlore.dev>
In-Reply-To: <409178@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#issuecomment-2913553532
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I read the upgrading docs correct there are config changes required, don't we need to update the module? [stalwartlabs/stalwart@`main`/UPGRADING.md](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md?rgh-link-date=2025-05-27T10%3A53%3A16Z)

We don't use any of the renamed options in the module if I'm not mistaken. In the future it would be nice to warn users about breaking changes, but I don't think we have a good mechanism to do that right now.

> 0.12.2 was also released which we could include

Updated.
