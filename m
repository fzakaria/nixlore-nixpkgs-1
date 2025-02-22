From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox4: add MacOS aarch64 support
Date: Sat, 22 Feb 2025 19:42:02 +0000
Message-ID: <384296.c2676367064@nixpkgs.nixlore.dev>
In-Reply-To: <384296@nixpkgs.nixlore.dev>
References: <384296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384296#issuecomment-2676367064
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better approach would be to split the derivation into 2 sub-files like [caprine]( https://github.com/NixOS/nixpkgs/tree/cd8bff555476d7f2d320650a897aa281bf606bcc/pkgs/by-name/ca/caprine-bin), since the build logic differ completely
