From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jetbrains: verify download urls
Date: Sun, 16 Jun 2024 06:25:20 +0000
Message-ID: <320186.c2171087715@nixpkgs.nixlore.dev>
In-Reply-To: <320186@nixpkgs.nixlore.dev>
References: <320186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320186#issuecomment-2171087715
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things are worth mentioning: a) They have changed the URLs for all MPS versions, not just for the most recent version. b) The [schemes](https://www.jetbrains.com/idea/download/other.html) [for](https://www.jetbrains.com/pycharm/download/other.html) [other](https://www.jetbrains.com/webstorm/download/other.html) [products](https://www.jetbrains.com/clion/download/other.html) are different from that for MPS. In fact, `versionMajorMinor` is solely used for MPS in the templates right now.

Besides, this change to the script is generic enough to support both the old and new schemes and does not restrict it to MPS.
