From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nodePackages.@ui5/cli
Date: Fri, 13 Sep 2024 17:21:13 +0000
Message-ID: <340952.c2349537704@nixpkgs.nixlore.dev>
In-Reply-To: <340952@nixpkgs.nixlore.dev>
References: <340952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340952#issuecomment-2349537704
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just do
```
postPatch = ''
  ln -s npm-shrinkwrap.json package-lock.json
'';
```
