From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Mon, 22 Jan 2024 20:48:17 +0000
Message-ID: <279285.c1904780855@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1904780855
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@huantianad 
I'm OK with the breaking change for `--jvm-arg` vs `JAVA_OPTS`, but you should have `jdk` as an input to the derivation as [I noted above](https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1889691095).  I think if you patch the script in a similar way to your existing change, it should be good. Can you explain your reluctance to have a dependency on `jdk` and instead have this be implicit? This is really not the NixOS way of doing things. 

Also, the breaking change needs a release note still, right?
