From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit{,hub,lab}: passthru `rev` based on `tag`
Date: Tue, 31 Dec 2024 14:11:09 +0000
Message-ID: <369506.c2566484449@nixpkgs.nixlore.dev>
In-Reply-To: <369506@nixpkgs.nixlore.dev>
References: <369506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369506#issuecomment-2566484449
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to stop using `src.tag`, then now is the time to stop passing it through. (`src.rev` is going to be a longer running project.) Should I instead remove it?
