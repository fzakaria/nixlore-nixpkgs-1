From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 04:17:38 +0000
Message-ID: <341219.r2317191722@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#pullrequestreview-2317191722
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Steam fails to launch with

```
[2024-09-19 22:16:48] Verifying installation...
[2024-09-19 22:16:48] Verification complete
UpdateUI: skip show logodlmopen steamui.so failed: /lib/libgdk_pixbuf-2.0.so.0: undefined symbol: g_task_set_static_name
Failed to load steamui.so - dlerror(): (null)
```
