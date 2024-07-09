From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 23:05:17 +0000
Message-ID: <325037.c2218899528@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2218899528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
default # [    3.888742] systemd[1]: miniflux.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
default # [    3.931554] systemd[1]: miniflux.service: Cannot add dependency job, ignoring: Unit miniflux.service has a bad unit file setting.
