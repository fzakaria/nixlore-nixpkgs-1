From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Tue, 16 Jan 2024 10:57:56 +0000
Message-ID: <281075.c1893513068@nixpkgs.nixlore.dev>
In-Reply-To: <281075@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#issuecomment-1893513068
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm wondering, why completely removing the log rotation? As logs are already captured on stdout by systemd, having them accumulate in /var/lib/slskd/logs (by default) is useless and takes more and more place…
