From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Sun, 22 Oct 2023 22:06:18 +0000
Message-ID: <261281.c1774212108@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-1774212108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can probably avoid the recompiling by placing the voice files at a predefined location and let them be managed by a nixos module.
