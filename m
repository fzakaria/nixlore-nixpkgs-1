From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: backport security fixes from 0.13.0
Date: Thu, 01 Feb 2024 22:10:19 +0000
Message-ID: <285541.c1922355229@nixpkgs.nixlore.dev>
In-Reply-To: <285541@nixpkgs.nixlore.dev>
References: <285541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285541#issuecomment-1922355229
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiles and runs according to logs. But I can't figure out how to start the web interface (which normally frigate runs on port 5000) to verify.

```
Feb 01 13:58:17 systemd[1]: /etc/systemd/system/frigate.service:11: Invalid option string, ignoring setting: ro
Feb 01 13:58:17 systemd[1]: Started frigate.service.
Feb 01 13:58:19 python3.11[743728]: 2024-02-01 13:58:19.632714: I tensorflow/core/platform/cpu_feature_guard.cc:182] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
Feb 01 13:58:19 python3.11[743728]: To enable the following instructions: SSE3 SSE4.1 SSE4.2 AVX AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] frigate.app                    INFO    : Starting Frigate (0.12.1)
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] peewee_migrate.logs            INFO    : Starting migrations
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] peewee_migrate.logs            INFO    : There is nothing to migrate
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] detector.cpu                   INFO    : Starting detection process: 743978
Feb 01 13:58:22 python3.11[743978]: INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] frigate.detectors              WARNING : CPU detectors are not recommended and should only be used for testing or for trial purposes.
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] frigate.app                    INFO    : Output process started: 743982
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] frigate.app                    INFO    : Camera processor started for wyze: 743987
Feb 01 13:58:22 python3.11[743972]: [2024-02-01 13:58:22] frigate.app                    INFO    : Capture process started for wyze: 743990
```
