From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.4.0 -> 0.6.0rc2
Date: Thu, 08 Feb 2024 13:16:48 +0000
Message-ID: <287239.c1934106646@nixpkgs.nixlore.dev>
In-Reply-To: <287239@nixpkgs.nixlore.dev>
References: <287239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287239#issuecomment-1934106646
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this version function properly on your device?

Yes, I had deployed `0.5.1` on one of my proxmox vm for more than a week, without any issues. 

> it fails to filter connections effectively.

Did you means the [routing](https://github.com/daeuniverse/dae/blob/main/docs/zh/configuration/routing.md) config will not works for you? If so, will try to reproduce on my vm (Seems also works fine for me).
