From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 22:28:08 +0000
Message-ID: <389194.c2719267080@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2719267080
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#389338 has the fix

> so the cause is curl behavior change

Yeah, it's definitely something that changed in 8.12.1, but it looks like this may have always been the intended behaviour (or at least since --netrc-optional was added).
