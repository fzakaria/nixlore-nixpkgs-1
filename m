From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2pdf: init at 0.8.2
Date: Sun, 13 Apr 2025 14:20:06 +0000
Message-ID: <398379.c2799971966@nixpkgs.nixlore.dev>
In-Reply-To: <398379@nixpkgs.nixlore.dev>
References: <398379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398379#issuecomment-2799971966
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing with following errors

```
building '/nix/store/vvfmrjfiqxny9ss99d147cgk45s5alc4-attrpaths-superset.json.drv'...
error:
```

```
       error: attribute 'disabledTests' already defined at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/pkgs/development/python-modules/cramjam/default.nix:49:3
       at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/pkgs/development/python-modules/cramjam/default.nix:59:3:
```

Other PRs looks having same error.

---

might be fixed in https://github.com/NixOS/nixpkgs/pull/398382
