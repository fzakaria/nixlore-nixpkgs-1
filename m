From: "jdm204" <jdm204@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fiji/ImageJ crashing with File > Open
Date: Mon, 11 Aug 2025 14:10:57 +0000
Message-ID: <370030.c3175023272@nixpkgs.nixlore.dev>
In-Reply-To: <370030@nixpkgs.nixlore.dev>
References: <370030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370030#issuecomment-3175023272
X-GitHub-Login: jdm204
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on NixOS 25.05, COSMIC desktop; launch FIJI, Plugins > New > Macro, then File > Open in the Macro window crashes everytime with

```
(java:25755): GLib-GIO-ERROR **: 15:24:38.900: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

A workaround for me is

```
steam-run , fiji
# , fiji fails
```
