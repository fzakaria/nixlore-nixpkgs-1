From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envision: Cannot build any profile outside of WiVRn
Date: Sun, 13 Apr 2025 03:47:46 +0000
Message-ID: <378252.c2799577900@nixpkgs.nixlore.dev>
In-Reply-To: <378252@nixpkgs.nixlore.dev>
References: <378252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378252#issuecomment-2799577900
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://gitlab.freedesktop.org/mateosss/basalt/-/merge_requests/67, which fixes the libtiff issue. If you're affected by this issue, go ahead and :+1: it. For the time being, you can point your basalt to `https://gitlab.freedesktop.org/pandapip1/basalt-monado.git` with branch `add-libtiff-cmakelists`.

With this, WMR builds but when trying to run, I get the following error:

```
/home/gavin/.local/share/envision/prefixes/73bf1a31-bac3-4d96-ae9e-6a96909d44d2/bin/monado-service: error while loading shared libraries: librealsense2.so.2.56: cannot open shared object file: No such file or directory
```

Will continue to troubleshoot.
