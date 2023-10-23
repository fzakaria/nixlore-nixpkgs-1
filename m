From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrak
Date: Mon, 23 Oct 2023 16:00:30 +0000
Message-ID: <262861.c1775521556@nixpkgs.nixlore.dev>
In-Reply-To: <262861@nixpkgs.nixlore.dev>
References: <262861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262861#issuecomment-1775521556
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove the seclists commit, and split up the commit containing rainbowcrack such that it looks like this:

```
maintainers: add tochiaha
rainbowcrack: init at 1.8-0kali1
```

It would be nice if you also could edit your PR title to be `rainbowcrack: init at 1.8-0kali1`

We'll also have to do some [patchelf-ing](https://nixos.wiki/wiki/Packaging/Binaries) in order to get this to work. I commented in the last PR that it would be nice to build from source, but it seems that the gitlab repository only distributes the binaries.
