From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnijfilter_2_80 : filter crash
Date: Wed, 27 Dec 2023 19:25:24 +0000
Message-ID: <276125.c1870569856@nixpkgs.nixlore.dev>
In-Reply-To: <276125@nixpkgs.nixlore.dev>
References: <276125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276125#issuecomment-1870569856
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ipoupaille does it work with

```
(pkgs.cnijfilter_2_80.overrideAttrs(old: {
hardeningDisable = [ "fortify3" ];
}))
```

(note `fortify3` rather than `fortify`)
