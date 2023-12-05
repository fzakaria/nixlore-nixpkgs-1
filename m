From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Tue, 05 Dec 2023 15:41:14 +0000
Message-ID: <272269.c1841048492@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1841048492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ vainfo
Trying display: wayland
libva info: VA-API version 1.20.0
Segmentation fault
```

Do you think this is a WSL thing or a nix thing?
Why is it that the firefox audio works when installing as single-user but not when installed via apt-get?
