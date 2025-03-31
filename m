From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: error with generated config
Date: Mon, 31 Mar 2025 05:24:43 +0000
Message-ID: <394799.c2765182488@nixpkgs.nixlore.dev>
In-Reply-To: <394799@nixpkgs.nixlore.dev>
References: <394799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394799#issuecomment-2765182488
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try disabling the plugins?
It's possible that one of them needs to be adapted for fish 4.

I don't encounter this issue, so it must be triggered by something in your config.

Can you try to pinpoint it by commenting out plugins and config until you find the part that triggers this message?
