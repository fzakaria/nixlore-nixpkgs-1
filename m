From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Mon, 23 Dec 2024 15:47:50 +0000
Message-ID: <355847.c2559933704@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2559933704
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another eval failure on memory:
> 
> https://github.com/NixOS/nixpkgs/actions/runs/12468993409/job/34801318849

The error I am seeing in your link is:

```
       >        error: attribute 'swig3' missing
       >        at /nix/store/6mzhh1mpc9w6xggfhw0mfibcwv7whvm7-source/pkgs/applications/video/kodi/unwrapped.nix:193:28:
       >           192|       "-DLIRC_DEVICE=/run/lirc/lircd"
       >           193|       "-DSWIG_EXECUTABLE=${buildPackages.swig3}/bin/swig"
       >              |                            ^
       >           194|       "-DFLATBUFFERS_FLATC_EXECUTABLE=${buildPackages.flatbuffers}/bin/flatc"
       >        Did you mean one of swig, sig, sigi, stig or swego?
```

That doesn't seem to be memory related.
