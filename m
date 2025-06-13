From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: Doesn't properly show fractional part of memory usage of processes
Date: Fri, 13 Jun 2025 04:54:02 +0000
Message-ID: <414830.c2969031084@nixpkgs.nixlore.dev>
In-Reply-To: <414830@nixpkgs.nixlore.dev>
References: <414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414830#issuecomment-2969031084
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DADA30000 Likely a btop issue, I provisioned an Arch container (using systemd-nspawn), generated the ru_RU.UTF-8 locale and run btop, I can see exactly the same behavior regarding memory units (seperated with comma without correct fractional parts)

In distrobox the situation is similar: your distrobox likely doesn't have the `ru_RU.UTF-8` locale configured, and you didn't run btop with the environment variable `LANG=ru_RU.UTF-8` so it looks normal

Also @SigmaSquadron I'm kinda confused about you saying "you need to fix your own locale" so I'd like to hear an explation
