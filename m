From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm-coverage: drop
Date: Wed, 26 Nov 2025 22:54:54 +0000
Message-ID: <415911.c3583476777@nixpkgs.nixlore.dev>
In-Reply-To: <415911@nixpkgs.nixlore.dev>
References: <415911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415911#issuecomment-3583476777
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. It was just removed without any stub "here was elm-coverage but no longer".

```
       error: undefined variable 'elm-coverage'
```
vs
```
       error: 'elmPackages.create-elm-app' has not had a release since December 2020, so it was removed.
```
