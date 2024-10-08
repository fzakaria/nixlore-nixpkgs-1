From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lzma data corruption issues behind proxy
Date: Tue, 08 Oct 2024 17:48:08 +0000
Message-ID: <322341.c2400473167@nixpkgs.nixlore.dev>
In-Reply-To: <322341@nixpkgs.nixlore.dev>
References: <322341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322341#issuecomment-2400473167
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of things in this company run behind aforementioned proxy, and so far nobody has to my knowledge isolated a consistent data corruption issue with it. Maybe I am unlucky and it's only triggered by something very specific yet legitimate that only Nix does, in which case this issue still has its place. In any case, "100% not a bug in Nix" is a simply baseless statement.

With these comments, this issue might be doomed, so I'm closing it to not waste anyone's time. To anyone else seeing similar symptoms of whatever is broken, please open a new issue and refer.
