From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacious plugins are hard to extend, causing infinite recursion
Date: Wed, 10 Apr 2024 16:04:24 +0000
Message-ID: <303143.c2047937338@nixpkgs.nixlore.dev>
In-Reply-To: <303143@nixpkgs.nixlore.dev>
References: <303143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303143#issuecomment-2047937338
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding `audacious`, did you try to add `audaciouaBare` instead?

`audaciousBare` is `audacious` without `audacious-plugins` as input, and it is used to break the loop.
