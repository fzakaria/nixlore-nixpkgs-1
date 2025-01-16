From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Thu, 16 Jan 2025 21:50:57 +0000
Message-ID: <358664.c2596973713@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2596973713
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added your branch for #374373 and now WiVRn builds correctly, but when attempting to start I get the following error:

```
/home/kyle/.local/share/envision/prefixes/wivrn_default/bin/wivrn-server: error while loading shared libraries: libavcodec.so.61: cannot open shared object file: No such file or directory
WiVRn exited with code 127
```
