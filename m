From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.tidymodels fails to load
Date: Thu, 03 Apr 2025 16:22:45 +0000
Message-ID: <395585.c2776332152@nixpkgs.nixlore.dev>
In-Reply-To: <395585@nixpkgs.nixlore.dev>
References: <395585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395585#issuecomment-2776332152
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have a directory `~/R/x86_64-pc-linux-gnu-library` containing libraries. Are these coming from my flake? I do not have R installed on my base system, I'm only using it in flakes. Can I delete this? There's also a `~/R/x86_64-redhat-linux-gnu-library`. Both have subdirectories 4.4 and 4.3.
