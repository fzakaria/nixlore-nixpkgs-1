From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.waitress-django/cudaPackages.saxpy/doc/test-runner: Use lib.fileset
Date: Sun, 31 Mar 2024 10:59:13 +0000
Message-ID: <300428.c2028643727@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428#issuecomment-2028643727
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Though I'd recommend explicitly selecting the files to be included using `fileset = unions [ ... ]`. This way, if you add new files, they won't change the result unless you include them too.
