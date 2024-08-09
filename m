From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Fri, 09 Aug 2024 14:24:23 +0000
Message-ID: <332183.c2278069923@nixpkgs.nixlore.dev>
In-Reply-To: <332183@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#issuecomment-2278069923
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the test failed for me:

> Exception: command `cat /var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl` failed (exit code 1)

![image](https://github.com/user-attachments/assets/bbe57972-8378-4e69-a3c9-9f4bb0dea63d)

Logs: https://termbin.com/6uhz

Command used: `nix build .#k3s.passthru.tests.containerd-config`
