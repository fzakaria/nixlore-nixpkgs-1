From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_18: init at 1.18.1
Date: Tue, 24 Dec 2024 18:18:25 +0000
Message-ID: <367931.c2561333459@nixpkgs.nixlore.dev>
In-Reply-To: <367931@nixpkgs.nixlore.dev>
References: <367931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367931#issuecomment-2561333459
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce the darwin failure. on aarch64-darwin I get
```
❯ nom-build -A elixir_1_18 -A beam.packages.erlang_26.elixir_1_18 -A beam.packages.erlang_27.elixir_1_18
Finished at 13:17:56 after 3s
/nix/store/k64c54b02pmll2n6hr508xh38a9nw7yl-elixir-1.18.1
/nix/store/nwdhibhq0w7wsl07fdylx5csm4r1a4mw-elixir-1.18.1
/nix/store/2lmc83w9jpdsnhyh6i6qg2w7grmrg1hx-elixir-1.18.1
```
