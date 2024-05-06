From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Mon, 06 May 2024 00:06:57 +0000
Message-ID: <297627.r2039843752@nixpkgs.nixlore.dev>
In-Reply-To: <297627@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#pullrequestreview-2039843752
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this similarly to @amarshall 

```
$ git revert 83f4512fb6176c1e6259ee2b07d99fbc5348b613
$ nix-shell ./maintainers/scripts/update.nix --argstr package davinci-resolve

Going to be running update for following packages:
 - davinci-resolve-18.6.5

Press Enter key to continue...

Running update for:
 - davinci-resolve-18.6.5: UPDATING ...
 - davinci-resolve-18.6.5: DONE.

Packages updated!
```

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
