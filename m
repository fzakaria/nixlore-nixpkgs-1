From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 08:06:58 +0000
Message-ID: <379731.c2924648464@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2924648464
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Actual changes look good, but it looks like you've ended up using a different formatting setup to what nixpkgs expects, as there's a bunch of unnecessary/unrelated formatting changes.
> 
> I did run nix fmt on the entire tree for the last commit. It seems that nixfmt-rfc-style might have made changes recently, hence why the small formatting differences

nixfmt definitely hasn't changed significantly recently. If it had, we would've done a separate treewide reformat.

Notice that only the files you've edited have been affected. Perhaps you have some formatter configured in your editor that runs on save?

---

I checked out the your PR before the formatting issues and ran `nix fmt`, no files were changed even with a fresh treefmt cache:

```
$ git show --no-patch --format=%H
c80d9c6a323ec1d311e2eba57021e38921899434
```

```
traversed 47991 files
emitted 43243 files for processing
formatted 43243 files (0 changed) in 2m11.437s
```
