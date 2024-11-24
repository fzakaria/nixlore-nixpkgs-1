From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] retroarch: refactor
Date: Sun, 24 Nov 2024 18:16:31 +0000
Message-ID: <358405.c2496152754@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405#issuecomment-2496152754
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason for this is because when you open a content and close it
(using `F1` -> `Close content`), RetroArch will reload the configs but
will ignore `--appendconfig`. This definitely looks like a bug, but
hardcoding the values works.

Submit issue upstream and link back here?
