From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: fix wrapper, 0.17.0 -> 0.18.2
Date: Fri, 09 Aug 2024 19:23:19 +0000
Message-ID: <325813.c2278600733@nixpkgs.nixlore.dev>
In-Reply-To: <325813@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813#issuecomment-2278600733
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have a question about the new wrapper: how do you make a dev shell that has a custom Python environment that also works when you run `xonsh` inside the dev shell, *and* the dev shell lets you import xonsh?
