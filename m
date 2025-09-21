From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add service config for hayabusa
Date: Sun, 21 Sep 2025 20:32:20 +0000
Message-ID: <381971.r3250145347@nixpkgs.nixlore.dev>
In-Reply-To: <381971@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971#pullrequestreview-3250145347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Works on my host system: 

```shellsession
systemctl status hayabusa.service 
● hayabusa.service - the hayabusa daemon
     Loaded: loaded (/etc/systemd/system/hayabusa.service; enabled; preset: ignored)
     Active: active (running) since Sun 2025-09-21 16:25:49 EDT; 12s ago
 Invocation: 77e1c52a5acd4463b45eac36ead7cca0
   Main PID: 20022 (hayabusa)
         IP: 78.6K in, 56.8K out
         IO: 4.3M read, 0B written
      Tasks: 18 (limit: 9286)
     Memory: 84.2M (peak: 85.3M)
        CPU: 2.395s
     CGroup: /system.slice/hayabusa.service
             └─20022 /nix/store/0kvfnacng1w5i9p8gpq5zykrimiwx9px-hayabusa-0.3.9/bin/hayabusa -d

Sep 21 16:25:49 jasi-asahi systemd[1]: Started the hayabusa daemon.
Sep 21 16:25:49 jasi-asahi hayabusa[20022]: Running as daemon
Sep 21 16:25:49 jasi-asahi hayabusa[20022]: Listening on /tmp/hayabusa
Sep 21 16:25:52 jasi-asahi hayabusa[20022]: Sent fetch!
Sep 21 16:25:54 jasi-asahi hayabusa[20022]: Sent fetch!
```

Please squash all commits and use standard commit conventions: it should be `nixos/hayabusa: init`
