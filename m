From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium does not show file dialogs under Sway
Date: Thu, 09 Nov 2023 10:27:36 +0000
Message-ID: <262286.c1803564615@nixpkgs.nixlore.dev>
In-Reply-To: <262286@nixpkgs.nixlore.dev>
References: <262286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262286#issuecomment-1803564615
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with `element-desktop` and other apps, also with Gnome installed but not used.
https://nixos.wiki/wiki/Sway#Using_NixOS suggests some workarounds for gtk applications. In my case, setting `wrapperFeatures.gtk = true` seems to be enough.

```
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
```
