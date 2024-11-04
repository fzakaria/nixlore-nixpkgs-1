From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.4.6 -> 1.4.7
Date: Mon, 04 Nov 2024 16:29:26 +0000
Message-ID: <352349.c2455165114@nixpkgs.nixlore.dev>
In-Reply-To: <352349@nixpkgs.nixlore.dev>
References: <352349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352349#issuecomment-2455165114
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah tracee has been busted for a bit. I've tried fixing it and updating for ZHF but the way they load libbpf has changed quite significantly meaning my patch to load our libbpf needs to change significantly :cry:
