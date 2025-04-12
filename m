From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 12 Apr 2025 15:31:32 +0000
Message-ID: <397036.c2798876487@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2798876487
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   Rebased onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/f675531bc7e6657c10a18b565cfebd8aa9e24c14)
*   In FHS commit: moved `makeWrapper` to Darwin section -- it's no longer needed for linux system.  Also change comment wording/style a bit, and fixed the commit hash in the commit message.
*   Removed Darwin support in a new commit at the head of the branch.  I changed my mind about [placing such a removal at the branch base](https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2787418178): If it turns out Darwin support is still needed and we have to revert that commit, then it's easier to revert if it's at the head of the branch.

    I'm not sure whether the update script is still correct.  I tested locally by setting the hash and the version to some bogus values, and it worked.

[Tomorrow might bring a new Zoom version](https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2751724354).  I probably cannot look into it before tuesday evening.
