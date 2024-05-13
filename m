From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Mon, 13 May 2024 10:59:00 +0000
Message-ID: <311004.c2107271212@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2107271212
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus Hi Samus 👋🏼

I ran this to get the output logs

```bash
nix run github:SuperSamus/nixpkgs/bottles-gstreamer-test#bottles --verbose --log-format raw
```

![image](https://github.com/NixOS/nixpkgs/assets/7412443/662c6849-ad4f-4c0c-96ce-da90bbaadfc3)

Still seeing the same message and no videos in game

![image](https://github.com/NixOS/nixpkgs/assets/7412443/e2a8c6e8-9d5f-44cd-a803-5daa9d22449d)
