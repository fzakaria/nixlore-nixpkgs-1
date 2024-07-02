From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add `rocmPath` to `LD_LIBRARY_PATH` in wrapper
Date: Tue, 02 Jul 2024 20:53:36 +0000
Message-ID: <323900.c2204394536@nixpkgs.nixlore.dev>
In-Reply-To: <323900@nixpkgs.nixlore.dev>
References: <323900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323900#issuecomment-2204394536
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
time=2024-07-02T13:52:48.375-07:00 level=WARN source=amd_linux.go:307 msg="unable to verify rocm library, will use cpu" error="no suitable rocm found, falling back to CPU"
time=2024-07-02T13:52:48.375-07:00 level=INFO source=types.go:98 msg="inference compute" id=0 library=cpu compute="" driver=0.0 name="" total="125.7 GiB" available="123.4 GiB"
```
~recent update seems to have broken it for me~ nvm, something else. Just went to 24.05 for now. Thanks and looking forward to the changes in unstable
