From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 2.10.34 -> 2.10.36
Date: Fri, 17 Nov 2023 19:13:38 +0000
Message-ID: <266010.r1737722244@nixpkgs.nixlore.dev>
In-Reply-To: <266010@nixpkgs.nixlore.dev>
References: <266010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266010#pullrequestreview-1737722244
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs fine on `x86_64-linux`.

---

Result of `nixpkgs-review pr 266010` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer

  14 packages built:

- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- toppler

Reviewed-by: 6t8k <6t8k@users.noreply.github.com>
