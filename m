From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 9.5.8 -> 9.5.9
Date: Fri, 30 Aug 2024 21:40:48 +0000
Message-ID: <338252.r2273532705@nixpkgs.nixlore.dev>
In-Reply-To: <338252@nixpkgs.nixlore.dev>
References: <338252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338252#pullrequestreview-2273532705
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change is good and I made a quick test it looks alright.

Result of `nixpkgs-review pr 338252` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mattermost
- mmctl

Fixes: MMSA-2024-00362, MMSA-2024-00373, MMSA-2024-00369, MMSA-2024-00358 and MMSA-2024-00351.

https://github.com/mattermost/mattermost/compare/v9.5.8...v9.5.9

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
