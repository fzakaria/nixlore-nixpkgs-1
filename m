From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql with pythonSupport = true
Date: Thu, 09 Jan 2025 13:46:06 +0000
Message-ID: <372333.c2580215367@nixpkgs.nixlore.dev>
In-Reply-To: <372333@nixpkgs.nixlore.dev>
References: <372333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372333#issuecomment-2580215367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, `python3` should be in `nativeBuildInputs`, not `buildInputs`.

I'd say it should be in both, right? We still need it at run-time, I guess.
