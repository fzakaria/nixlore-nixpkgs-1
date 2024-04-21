From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.5.0 -> 0.5.1
Date: Sun, 21 Apr 2024 10:14:31 +0000
Message-ID: <304692.c2067991161@nixpkgs.nixlore.dev>
In-Reply-To: <304692@nixpkgs.nixlore.dev>
References: <304692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304692#issuecomment-2067991161
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interested in the update since it now looks for software in $PATH instead of hardcoding some nix paths like ~/.profile/bin.
I've had this when trying:
```
Crash keys:
  "variations" = "f38ef081-ca7d8d80,9481ce98-3d47f4f4,70678518-206f6a6e,be338734-4866ef6e,5f9907a9-206f6a6e,8eeccb9a-c35b209e,2b465683-206f6a6e,52fc7926-ee3d6169,a41a7188-b184655b,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-13" = "--user-data-dir=/home/teto/.config/Popcorn-Time"
  "switch-12" = "--no-sandbox"
  "switch-11" = "--enable-node-worker"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,4708491027626450948,1756338930353008112"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/i5cvywc36gxkdpvz808892q91z85i78f-popcorn"
  "switch-4" = "--user-data-dir=/home/teto/.config/Popcorn-Time"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=383654"
  "switch-1" = "--no-sandbox"
  "num-switches" = "15"
  "osarch" = "x86_64"
  "pid" = "383830"
  "ptype" = "gpu-process"

[0421/121133.918306:ERROR:process_memory_range.cc(75)] read out of range
[383652:383652:0421/121133.950850:ERROR:gpu_process_host.cc(1006)] GPU process exited unexpectedly: exit_code=133
DRI driver not from this Mesa build ('24.0.3' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('24.0.3' vs '24.0.5')
failed to bind extensions
DRI driver not from this Mesa build ('24.0.3' vs '24.0.5')
failed to bind extensions
[383841:383851:0421/121134.032191:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
```
