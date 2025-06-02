From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: release-20231010 -> release-20250330, init bleed, add updateScript
Date: Mon, 02 Jun 2025 13:37:30 +0000
Message-ID: <395209.c2930775693@nixpkgs.nixlore.dev>
In-Reply-To: <395209@nixpkgs.nixlore.dev>
References: <395209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395209#issuecomment-2930775693
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's explicitly frowned upon https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

>> Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so.

I think there's a pretty good case for it, and I would certainly defer to the maintainer.  It's different if you're pinning a version of something that someone else maintains.
