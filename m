From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: SCHED_DEBUG is removed in 6.15
Date: Mon, 07 Apr 2025 12:50:04 +0000
Message-ID: <395557.c2783230368@nixpkgs.nixlore.dev>
In-Reply-To: <395557@nixpkgs.nixlore.dev>
References: <395557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395557#issuecomment-2783230368
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit 1: can you please reword the commit message to explain what it actually does? Maybe something like `linux/common-config: SCHED_DEBUG is removed in 6.15`

Nit 2: do we know why the option was removed? What happens to the files it used to protect?
