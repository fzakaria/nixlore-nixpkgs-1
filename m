From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ESPHome module: Failure to compile firmware because of DynamicUsers
Date: Wed, 04 Sep 2024 17:06:25 +0000
Message-ID: <339557.c2329580082@nixpkgs.nixlore.dev>
In-Reply-To: <339557@nixpkgs.nixlore.dev>
References: <339557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339557#issuecomment-2329580082
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you attach the exact config file you are using.

Have you tried to compile the firmware manually?

```console
nix-shell -p esphome --command 'esphome compile /var/lib/esphome/DEVICE-CONFIG.yaml'
```
