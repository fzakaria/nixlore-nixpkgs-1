From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cup
Date: Mon, 26 May 2025 18:40:00 +0000
Message-ID: <410427.c2910428433@nixpkgs.nixlore.dev>
In-Reply-To: <410427@nixpkgs.nixlore.dev>
References: <410427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410427#issuecomment-2910428433
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dennisoderwald 
So, i went ahead and did it for the challenge. Its still not fully baked (arm support? or maybe even MacOS?).
Anyway, it seems to work for x86_64 on linux on nixpkgs-25.05 and unstable.

I would be quite happy if you tested it and gave feedback.

you can try the results using
```sh
nix run github:kuflierl/NUR#cup-docker
```
Its also available in NUR using:
```sh
nix run nur#repos.kuflierl.cup-docker
```
or if you don't like flakes
```sh
nix-shell -p nur.repos.kuflierl.cup-docker
```

After getting it a bit cleaner i will probably attempt to upstream it.
