From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Wed, 26 Mar 2025 18:13:35 +0000
Message-ID: <386789.c2755368404@nixpkgs.nixlore.dev>
In-Reply-To: <386789@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#issuecomment-2755368404
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that Pulumi requires `protobuf4` for Python packages. Build all Pulumi packages, SDKs and tests with:

I am running the snippet from the description on x86_64-linux and I get this:

```
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for pulumi-3.156.0-py3-none-any.whl
       >   - pytest-watch not installed
       For full logs, run 'nix log /nix/store/ry4rkvq95w12sryzjcngcj6ayazhfs7a-python3.12-pulumi-3.156.0.drv'.
```
