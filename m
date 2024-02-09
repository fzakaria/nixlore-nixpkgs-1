From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Fri, 09 Feb 2024 19:40:54 +0000
Message-ID: <273998.c1936501364@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1936501364
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a flake-based system, so I ran `nix build nixpkgs#grafana.goModules`. Nevertheless, the path `result/github.com/microsoft~nix~case~hack~1/go-mssqldb` did get generated. Hopefully that's helpful!
