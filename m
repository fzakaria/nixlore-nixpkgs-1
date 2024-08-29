From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: darwin-fix
Date: Thu, 29 Aug 2024 08:52:11 +0000
Message-ID: <338033.c2317060464@nixpkgs.nixlore.dev>
In-Reply-To: <338033@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033#issuecomment-2317060464
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix run -L github:booxter/nixpkgs/fix-kitty-and-darwin-tests\#kitty 
```
worked for me, which is a combination of this PR and #338070 , however, at runtime kitty failed to select the correct font (which looks like a regression, since it works fine now):
```
[0.235] The font FiraCode Nerd Font was not found, falling back to Menlo
```
