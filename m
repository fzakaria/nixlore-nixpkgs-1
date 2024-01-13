From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Sat, 13 Jan 2024 12:21:02 +0000
Message-ID: <280539.c1890437019@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1890437019
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide the exact steps you use to set this up?

I actually just tried it and the shortcuts worked for me. I did `nix build .#jupyter` on the latest Nixpkgs `master`, and ran `./result/bin/jupyter-notebook`.

```
tom in /tmp/tmp.JlmE6JynK8 λ /nix/store/azm23k80ywr6v39imk7m0c7wysn4np4y-python3-3.11.7-env/bin/jupyter-notebook --version
7.0.6
tom in /tmp/tmp.JlmE6JynK8 λ /nix/store/azm23k80ywr6v39imk7m0c7wysn4np4y-python3-3.11.7-env/bin/jupyter-lab --version
4.0.10
```

I'd also suggest opening the browser console and looking for errors when you try to use the shortcuts.
