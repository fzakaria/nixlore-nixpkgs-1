From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-{input,video}-*: remove darwin exclusions
Date: Wed, 20 Aug 2025 02:39:23 +0000
Message-ID: <399650.c3203965443@nixpkgs.nixlore.dev>
In-Reply-To: <399650@nixpkgs.nixlore.dev>
References: <399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399650#issuecomment-3203965443
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399650`
Commit: `ad77d48f3219d9ddc70844cb664d4fb46288ce3b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xquartz

  :white_check_mark: 9 packages built:

- xdummy
- xorg.xf86inputvoid
- xorg.xf86videodummy
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xinit
- xorg.xorgserver
- xorg.xorgserver.dev

---

Error logs: `aarch64-darwin`

xquartz
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
substituteStream() in derivation xquartz-21.1.18: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/mrwiq8k8dp2jcrpwkmza7sdg32538r6l-xquartz-21.1.18/bin/startx&#x27;)
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern bindir=/nix/store/3xfvj3lwjwgpx02n0zsq9l47m2jwyn7n-xinit-1.4.4/bin doesn&#x27;t match anything in file &#x27;/nix/store/mrwiq8k8dp2jcrpwkmza7sdg32538r6l-xquartz-21.1.18/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern defaultserver=/nix/store/4aa5knv2zgrjjrl3wwnn9p2930j7waqy-xorg-server-21.1.18/bin/X doesn&#x27;t match anything in file &#x27;/nix/store/mrwiq8k8dp2jcrpwkmza7sdg32538r6l-xquartz-21.1.18/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern eval\ xinit doesn&#x27;t match anything in file &#x27;/nix/store/mrwiq8k8dp2jcrpwkmza7sdg32538r6l-xquartz-21.1.18/bin/startx&#x27;
substitute(): ERROR: file &#x27;/nix/store/mrwiq8k8dp2jcrpwkmza7sdg32538r6l-xquartz-21.1.18/etc/X11/xinit/privileged_startx.d/20-font_cache&#x27; does not exist</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xquartz

  :white_check_mark: 9 packages built:

- xdummy
- xorg.xf86inputvoid
- xorg.xf86videodummy
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xinit
- xorg.xorgserver
- xorg.xorgserver.dev

---

Error logs: `x86_64-darwin`

xquartz
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
substituteStream() in derivation xquartz-21.1.18: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/k2dbgxkvwyb5j41siyxhr9la8rc9yj87-xquartz-21.1.18/bin/startx&#x27;)
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern bindir=/nix/store/cd851kdvn1197jbq08ai7cxhwwrgq9v4-xinit-1.4.4/bin doesn&#x27;t match anything in file &#x27;/nix/store/k2dbgxkvwyb5j41siyxhr9la8rc9yj87-xquartz-21.1.18/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern defaultserver=/nix/store/4rcp8k7spby1avknsiws51zwpb6gwdf9-xorg-server-21.1.18/bin/X doesn&#x27;t match anything in file &#x27;/nix/store/k2dbgxkvwyb5j41siyxhr9la8rc9yj87-xquartz-21.1.18/bin/startx&#x27;
substituteStream() in derivation xquartz-21.1.18: WARNING: pattern eval\ xinit doesn&#x27;t match anything in file &#x27;/nix/store/k2dbgxkvwyb5j41siyxhr9la8rc9yj87-xquartz-21.1.18/bin/startx&#x27;
substitute(): ERROR: file &#x27;/nix/store/k2dbgxkvwyb5j41siyxhr9la8rc9yj87-xquartz-21.1.18/etc/X11/xinit/privileged_startx.d/20-font_cache&#x27; does not exist</pre>
