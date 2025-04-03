From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.tidymodels fails to load
Date: Thu, 03 Apr 2025 18:28:20 +0000
Message-ID: <395585.c2776607419@nixpkgs.nixlore.dev>
In-Reply-To: <395585@nixpkgs.nixlore.dev>
References: <395585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395585#issuecomment-2776607419
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out to be the `~/R` directory. I moved it and tidymodels loaded just fine. My conjecture is that, in the past, I ran `install.packages` which populated this directory, and that directory was searched before the shell/flake environment.

Thank you very much for your help. I learned a lot.
