From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311packages.jedi-language-server: 0.41.0 -> 0.41.1
Date: Tue, 24 Oct 2023 17:04:46 +0000
Message-ID: <262971.c1777663433@nixpkgs.nixlore.dev>
In-Reply-To: <262971@nixpkgs.nixlore.dev>
References: <262971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262971#issuecomment-1777663433
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small nit: The commit title should be:

```
python311Packages.jedi-language-server: ...
```

Changing that would make ofborg automatically test it for all platforms. Let's test it manually:

@ofborg build python3.pkgs.jedi-language-server
