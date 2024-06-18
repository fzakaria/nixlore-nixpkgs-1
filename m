From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] A few misc BSD related cleanups
Date: Tue, 18 Jun 2024 19:23:40 +0000
Message-ID: <320840.r2126306604@nixpkgs.nixlore.dev>
In-Reply-To: <320840@nixpkgs.nixlore.dev>
References: <320840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320840#pullrequestreview-2126306604
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All of the changes seem to fall into one of two categories:

- new features (to my eye, implemented thoughtfully and maintainably, in many cases copied from the heavily-reviewed FreeBSD code)
- one-to-one changes to take advantage of those new features, and additions/removals of dependencies to match new needs

lgtm!

Reviewed-by: rhelmot <rhelmot@users.noreply.github.com>
