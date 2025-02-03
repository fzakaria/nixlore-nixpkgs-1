From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Mon, 03 Feb 2025 07:07:01 +0000
Message-ID: <375062.c2630134133@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2630134133
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, indeed we can use a symlink in /etc. And in that case, we can bake it into systemd. So sending upstream a patch that makes this path configurable might be worth a shot, as we then would only configure it with mesonFlags and not have to carry our downstream patch indefinitely.
