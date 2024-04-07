From: "vpochapuis" <vpochapuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 03:27:32 +0000
Message-ID: <301890.c2041294621@nixpkgs.nixlore.dev>
In-Reply-To: <301890@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#issuecomment-2041294621
X-GitHub-Login: vpochapuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that CI reports the build to fail to fetch the `src`. It seems the `version` is wrong. https://github.com/esp-rs/embuild/releases/tag/ldproxy-v0.3.2

Hello~
Thank you for taking a look at this PR!
Indeed the version is wrong, by wanting to stay as close as possible to the original PR i missed the fact that `embuild` now uses `tags` instead of previously using `releases`. (https://github.com/esp-rs/embuild/releases/tag/v0.31.4).
I will correct this.
Now i am wondering why importing the package on my other project and shell worked. Is it due to the hash being the same as the one i used during my previous tests?
I must miss an important concept of how this works in order to make sure it works correctly.
