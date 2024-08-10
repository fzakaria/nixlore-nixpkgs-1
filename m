From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sat, 10 Aug 2024 18:46:40 +0000
Message-ID: <333731.c2282243016@nixpkgs.nixlore.dev>
In-Reply-To: <333731@nixpkgs.nixlore.dev>
References: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731#issuecomment-2282243016
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that hydra can build it just fine, this must be an issue of your machine.

Any "anti" virus snakeoil or similar garbage daemons running that might interfere?

Other than that, monitor CPU, memory usage and IO while it's running; what's happening on the system?
