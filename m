From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hieroglyph: fix build failure
Date: Fri, 02 May 2025 12:28:50 +0000
Message-ID: <403481.c2847092779@nixpkgs.nixlore.dev>
In-Reply-To: <403481@nixpkgs.nixlore.dev>
References: <403481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403481#issuecomment-2847092779
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/lzz299wyhjs2dgl9lgzc7b3wpm980mj1-python3.12-hieroglyph-2.1.0/bin/.hieroglyph-wrapped", line 6, in <module>
    from hieroglyph.quickstart import main
  File "/nix/store/xr7rngfy4cfg89ki34zmb1qcv08ma2gi-python3.13-hieroglyph-2.1.0/lib/python3.13/site-packages/hieroglyph/quickstart.py", line 8, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
