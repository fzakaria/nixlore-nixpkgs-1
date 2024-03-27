From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2024-03-26
Date: Wed, 27 Mar 2024 10:40:15 +0000
Message-ID: <299453.c2022440192@nixpkgs.nixlore.dev>
In-Reply-To: <299453@nixpkgs.nixlore.dev>
References: <299453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299453#issuecomment-2022440192
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `CPU_FREQ_DEFAULT_GOV_SCHEDUTIL` enabled in the common kernel now while `CPU_FREQ_DEFAULT_GOV_PERFORMANCE` is used by xanmod upstream

If xanmod explicitly changes it to that, we should set it for the xanmod kernel too.
