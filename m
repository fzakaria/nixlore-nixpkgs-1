From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: use autoPatchelf, cleanup manual patchelf
Date: Wed, 24 Apr 2024 17:33:59 +0000
Message-ID: <306494.c2075481495@nixpkgs.nixlore.dev>
In-Reply-To: <306494@nixpkgs.nixlore.dev>
References: <306494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306494#issuecomment-2075481495
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message

>The removed comment is no longer true, the bundled library no longer
exists. Use the default hook again to allow autoPatchelf to pick up
the bundled libraries

is missing dot at the end.
