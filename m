From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bluetooth: add systemd hardening
Date: Thu, 30 Jan 2025 10:37:20 +0000
Message-ID: <377927.c2624117085@nixpkgs.nixlore.dev>
In-Reply-To: <377927@nixpkgs.nixlore.dev>
References: <377927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377927#issuecomment-2624117085
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Todo: set `RestrictNamespaces = true;` instead, that is the clean way after rereading https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RestrictNamespaces=~~
done
