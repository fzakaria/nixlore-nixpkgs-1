From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] nixos/sssd: fix KCM to use new krb5 settings
Date: Wed, 17 Jul 2024 22:09:49 +0000
Message-ID: <327930.r2184174596@nixpkgs.nixlore.dev>
In-Reply-To: <327930@nixpkgs.nixlore.dev>
References: <327930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327930#pullrequestreview-2184174596
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is acceptable to backport because it's fixing a broken module config (`services.sssd.kcm = true;` can't work in the release without this fix).

Reviewed-by: danc86 <danc86@users.noreply.github.com>
