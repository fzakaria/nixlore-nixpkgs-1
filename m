From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Fri, 26 Dec 2025 14:35:57 +0000
Message-ID: <354949.c3692954160@nixpkgs.nixlore.dev>
In-Reply-To: <354949@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#issuecomment-3692954160
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird I thought you merged it but turns out I merged it, maybe I clicked on the wrong PR...? Anyway I'll append more explanation in a follow up PR

CI wasn't passing due to a missing redirect which I fixed in the force-push. You enabled auto-merge previously, looks like that forces a merge whenever the checks are green. I'll disable auto-merge before force-pushes next time.

Even if the documentation is not perfect in this state, it's better than not having it. I'm looking forward to follow up improvements :)
