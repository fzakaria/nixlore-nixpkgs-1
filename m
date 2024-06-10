From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 10:42:43 +0000
Message-ID: <318306.c2158001770@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#issuecomment-2158001770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything done except for the `adm` group change. I propose we merge this in as-is.

if adding the group becomes necessary, we can still fix it in a followup. It wasn't necessary for grafana-agent to get systemd journal logs collected, so I'd be surprised it'd be necessary for alloy.
