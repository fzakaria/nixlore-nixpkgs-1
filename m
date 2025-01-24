From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/nixos symlink no longer works on nixos-unstable-small
Date: Fri, 24 Jan 2025 06:03:15 +0000
Message-ID: <350036.c2611671716@nixpkgs.nixlore.dev>
In-Reply-To: <350036@nixpkgs.nixlore.dev>
References: <350036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350036#issuecomment-2611671716
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it seems like this issue has existed from 2.24.x? How come its not being addressed? does this not break everyones install?

This only breaks channels. Switching to flakes and registries bypasses the issue entirely. That is what I did and just am not touching anything with channels. That may be way there are not many reports.
