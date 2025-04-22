From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: add patch fixing libevent name in the .pc file
Date: Tue, 22 Apr 2025 15:48:46 +0000
Message-ID: <396426.r2784576765@nixpkgs.nixlore.dev>
In-Reply-To: <396426@nixpkgs.nixlore.dev>
References: <396426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396426#pullrequestreview-2784576765
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked the package outputs for `x86_64-linux` and `aarch64-linux` and they look good to me.

This is a minor fix which has already been merged upstream five years ago, and I was surprised to see that there hasn’t been any release since then.

Reviewed-by: illdefined <illdefined@users.noreply.github.com>
