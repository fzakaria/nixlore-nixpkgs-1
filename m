From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Fri, 11 Oct 2024 21:35:20 +0000
Message-ID: <345121.r2363591555@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#pullrequestreview-2363591555
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The snippet @infinisil shared does not strike me as particularly complex if I'm honest but it's not up to me to decide that.

It's a good workaround, but now that #346299 has been merged I think `listsAsDuplicateKeys` is the better solution.

The complexity difference isn't that significant, but with this approach any new list fields that are added in the future will automatically be supported (making maintenance easier)

Thanks @MithicSpirit!!

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
