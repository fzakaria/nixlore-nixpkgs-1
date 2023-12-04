From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Mon, 04 Dec 2023 08:33:16 +0000
Message-ID: <269750.c1838064408@nixpkgs.nixlore.dev>
In-Reply-To: <269750@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#issuecomment-1838064408
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nicer if this would be one package with different outputs but due to different go.mod files which is rather unusual, this doesn't work.

Hmm, I wonder, if I didn't use `buildGoModule`, and created a single `snippetexpander` package with the dependencies for all of the binaries in it and let `make` do its thing, would that open it up to using multiple outputs?
