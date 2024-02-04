From: "GK-Gaming" <GK-Gaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: alsa-plugins (missing libsamplerate and lavrate plugins)
Date: Sun, 04 Feb 2024 12:23:05 +0000
Message-ID: <286269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286269
X-GitHub-Login: GK-Gaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the alsa-plugins package is missing the libsamplerate plugins (aswell as lavrate)

here are the files that should be there, as in arch linux (might have to change a little):
```
etc/alsa/conf.d/10-samplerate.conf
usr/lib/alsa-lib/libasound_module_rate_samplerate.so
usr/lib/alsa-lib/libasound_module_rate_samplerate_best.so
usr/lib/alsa-lib/libasound_module_rate_samplerate_linear.so
usr/lib/alsa-lib/libasound_module_rate_samplerate_medium.so
usr/lib/alsa-lib/libasound_module_rate_samplerate_order.so
usr/share/alsa/alsa.conf.d/10-samplerate.conf
usr/share/doc/alsa-plugins/samplerate.txt
```

and here lavrate:
```
etc/alsa/conf.d/10-rate-lav.conf
usr/lib/alsa-lib/libasound_module_rate_lavrate.so
usr/lib/alsa-lib/libasound_module_rate_lavrate_fast.so
usr/lib/alsa-lib/libasound_module_rate_lavrate_faster.so
usr/lib/alsa-lib/libasound_module_rate_lavrate_high.so
usr/lib/alsa-lib/libasound_module_rate_lavrate_higher.so
usr/share/alsa/alsa.conf.d/10-rate-lav.conf
usr/share/doc/alsa-plugins/lavrate.txt
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286269
