From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: fix devmode for manuals
Date: Wed, 22 Jan 2025 17:49:04 +0000
Message-ID: <375194.c2607888126@nixpkgs.nixlore.dev>
In-Reply-To: <375194@nixpkgs.nixlore.dev>
References: <375194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375194#issuecomment-2607888126
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not sure what ofborg is trying to tell me here...

```log
Cannot nix-instantiate `docs` because:
error: attribute 'docs' in selection path 'docs' not found
       Did you mean one of dcs, doas, aocd, boca or bochs?
Cannot nix-instantiate `docs.passthru.tests` because:
error: attribute 'docs' in selection path 'docs.passthru.tests' not found
       Did you mean one of dcs, doas, aocd, boca or bochs?
```

Where does it even get `docs`? I wasn't involved in anything like that here.
