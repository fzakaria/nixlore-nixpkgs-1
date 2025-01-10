From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 10 Jan 2025 02:00:50 +0000
Message-ID: <372170.c2581585799@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2581585799
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About naming, it seems you haven't considered changing the 'services' part 🤔

Systemd base resource names are `units` not `services`, and this terminology works for all resource types that systemd supports, like services, timer, target, socket, mount...

So in our case we could have `system.units` ?

Although this might easily increase the coverage support for types of manageable systemd resources, it might be too much for this proposal 🤔
