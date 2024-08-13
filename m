From: "aca" <aca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Oracle instant Client libraries
Date: Tue, 13 Aug 2024 13:21:14 +0000
Message-ID: <310876.c2286240797@nixpkgs.nixlore.dev>
In-Reply-To: <310876@nixpkgs.nixlore.dev>
References: <310876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310876#issuecomment-2286240797
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
default = pkgs.mkShell {
  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [pkgs.oracle-instantclient]};
  '';
};
```

This works for me.
