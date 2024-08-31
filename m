From: "garethstokes" <garethstokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sat, 31 Aug 2024 00:53:10 +0000
Message-ID: <311161.c2322640590@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2322640590
X-GitHub-Login: garethstokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a collision error when adding fastapi from python packages. 

```
pkgs.python312.withPackages (pp: [
   pp.fastapi
]);
```

```
> error: collision between `/nix/store/jjlprf16a0skl1pmqxkgbzg96f59mr38-python3.12-fastapi-cli-0.0.4/bin/fastapi' and `/nix/store/zm8in64c2gzbnfc6cajc2v5v14l5q8fv-python3.12-fastapi-0.112.0/bin/fastapi'
```

is there a workaround?
