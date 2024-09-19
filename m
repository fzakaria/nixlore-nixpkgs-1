From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 19 Sep 2024 18:00:14 +0000
Message-ID: <341219.c2361842746@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2361842746
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main thing I was worried about with protontricks for this change was the non bwrapped environment, but it looks like it's still working!

```
prontontricks --no-bwrap --gui
```

I specifically had to use protontricks with `steam-run` though, it looks like Lix 2.91 is crashing on `steam-run-free` right now (and I'm not 100% sure why yet):
```
$ nix build .#steam-run-free -L
error: [json.exception.type_error.302] type must be string, but is null
```
