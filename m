From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Wed, 12 Mar 2025 22:08:30 +0000
Message-ID: <389194.c2719239650@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2719239650
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the cause is curl behavior change and `--netrc` is for support private repos. thanks for the fix
