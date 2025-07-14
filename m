From: "satabin" <satabin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: constant crashes on random features
Date: Mon, 14 Jul 2025 18:15:18 +0000
Message-ID: <411519.c3070522607@nixpkgs.nixlore.dev>
In-Reply-To: <411519@nixpkgs.nixlore.dev>
References: <411519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411519#issuecomment-3070522607
X-GitHub-Login: satabin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm it happens with 7.2.1.
Looking into the unit status, I see that the last logged line is:

```
peertube.service: bpf-firewall: Attaching egress BPF program to cgroup /sys/fs/cgroup/system.slice/peertube.service failed: Invalid argument
```

I am not sure yet what could cause this as I have not investigated further but it makes my instance unusable.
