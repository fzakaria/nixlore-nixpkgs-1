From: "Valerie9686" <Valerie9686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: fix nginx options and make slskd.yml writable
Date: Wed, 18 Feb 2026 23:47:25 +0000
Message-ID: <291684.c3923864533@nixpkgs.nixlore.dev>
In-Reply-To: <291684@nixpkgs.nixlore.dev>
References: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684#issuecomment-3923864533
X-GitHub-Login: Valerie9686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we should remove the `environmentFile` option. It can be used to set other options that users may want to hide (i.e., soulseek username), and the removal introduces a breaking change.

especially now that [slskd 24.4](https://github.com/slskd/slskd/releases/tag/0.24.4) is introducing gluetun integration which needs an API key `SLSKD_VPN_GLUETUN_API_KEY` 

EDIT: didn't realize how old this PR is
