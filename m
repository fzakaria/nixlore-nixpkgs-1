From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Thu, 26 Jun 2025 01:17:56 +0000
Message-ID: <418336.c3006703071@nixpkgs.nixlore.dev>
In-Reply-To: <418336@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#issuecomment-3006703071
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol
Thank you for your review! I've fixed.

I want you to ask one more thing.
I've also added a commit for the compatibility-improving symlink I [mentioned earlier](https://github.com/NixOS/nixpkgs/pull/418336#issuecomment-2989949165).

```nix
  postInstall = ''
    ln -s $out/bin/${finalAttrs.pname} $out/bin/vscode-json-language-server
  '';
```

Is it ok or not? If not, I will remove this change.
