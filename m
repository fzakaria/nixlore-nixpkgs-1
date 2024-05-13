From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: init at 0.6.0
Date: Mon, 13 May 2024 09:22:43 +0000
Message-ID: <311060.c2107074246@nixpkgs.nixlore.dev>
In-Reply-To: <311060@nixpkgs.nixlore.dev>
References: <311060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311060#issuecomment-2107074246
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I'm confused, I'm not the PR's author, and there was no outstanding feedback.

Regarding CI not running, my *guess* would be that there was something broken on `master` at the time ofborg eval'ed nixpkgs for this PR, in a way that didn't cause a global eval failure.  That's supported by the ofborg re-eval I requested, which did correctly [report the changes](https://gist.github.com/GrahamcOfBorg/d55b4e95e1889d583339afe72ac75a3f)
