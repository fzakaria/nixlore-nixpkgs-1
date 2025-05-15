From: "CUexter" <CUexter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Thu, 15 May 2025 04:55:18 +0000
Message-ID: <353059.c2882332542@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2882332542
X-GitHub-Login: CUexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre i tried after the pr was merged and sadly it still doesnt work.
```
Error response from daemon: could not select device driver "nvidia" with capabilities: [[gpu]]
```
