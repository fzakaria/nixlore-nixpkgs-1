From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Wed, 04 Dec 2024 23:50:15 +0000
Message-ID: <324551.c2518790807@nixpkgs.nixlore.dev>
In-Reply-To: <324551@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#issuecomment-2518790807
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `_7zz` unarchiver fails with an `ERROR: Dangerous link path` during the unpackPhase on my `x86_64-darwin` system. I have submitted a pull request #361912 to revert to using `undmg` because that fixes the issue on my system. But thought I should give a heads up here in case that would break something on other platforms.
