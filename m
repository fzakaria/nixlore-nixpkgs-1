From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] weston: 13.0.1 -> 13.0.2
Date: Sat, 08 Jun 2024 11:10:33 +0000
Message-ID: <317631.r2105831933@nixpkgs.nixlore.dev>
In-Reply-To: <317631@nixpkgs.nixlore.dev>
References: <317631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317631#pullrequestreview-2105831933
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [release notes](https://gitlab.freedesktop.org/wayland/weston/-/releases/13.0.2) for 13.0.2 state:

> **PLEASE NOTE THAT THIS RELEASE IS BROKEN. DO NOT USE**
> 
> Due to a few issues (script missing to account for [at]upstream, glab creating automatically tags with the default main branch, me not having a branch entry in the git config), 13.0.1 and 13.0.2 were released based on the main branch rather than correct 13 branch.
>
> For 13.0.1 I've deleted and re-created it but that turned out to be an issue as some mirrors somehow pulled that instantly.
> 
> For 13.0.2 (this broken point release) I realized what was causing it.
> 
> Please 13.0.3 point release which now points to the correct 13.0 branch: https://gitlab.freedesktop.org/wayland/weston/-/releases/13.0.3
