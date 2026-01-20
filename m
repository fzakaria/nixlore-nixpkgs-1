From: "stvhay" <stvhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Tue, 20 Jan 2026 17:38:03 +0000
Message-ID: <376958.c3774139945@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3774139945
X-GitHub-Login: stvhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize if this is the wrong place to bring this up, but I am still getting this warning whenever i am using a direnv. I am using nix-darwin as a base.

system level:
```
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
```

direnv level:
```
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
```
