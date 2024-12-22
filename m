From: "liyderek" <liyderek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: EVDI
Date: Sun, 22 Dec 2024 04:45:55 +0000
Message-ID: <365907.c2558329962@nixpkgs.nixlore.dev>
In-Reply-To: <365907@nixpkgs.nixlore.dev>
References: <365907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365907#issuecomment-2558329962
X-GitHub-Login: liyderek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this, evdi fails to build on my asahi linux m1 macbook pro with driver version 600. Here's the line that's causing the issue.
```cpp
/build/source/module/evdi_modeset.c:507:10: error: 'const struct drm_mode_config_funcs' has no member named 'output_poll_changed'
  507 |         .output_poll_changed = NULL,
      |          ^~~~~~~~~~~~~~~~~~~
```
