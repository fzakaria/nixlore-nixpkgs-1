From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: 0-unstable-2025-04-14 -> 0-unstable-2025-04-23
Date: Wed, 23 Apr 2025 15:30:31 +0000
Message-ID: <401058.c2824700607@nixpkgs.nixlore.dev>
In-Reply-To: <401058@nixpkgs.nixlore.dev>
References: <401058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401058#issuecomment-2824700607
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. It does unfortunately omit correction of the licence information.

The repository contains a standard MIT licence while the `meta.license` attribute is specified as `lib.licenses.free`. This should be changed to `lib.licenses.mit`.
