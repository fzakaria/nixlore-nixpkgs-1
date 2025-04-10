From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: build from source
Date: Thu, 10 Apr 2025 22:04:27 +0000
Message-ID: <397639.c2795263122@nixpkgs.nixlore.dev>
In-Reply-To: <397639@nixpkgs.nixlore.dev>
References: <397639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397639#issuecomment-2795263122
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm 99% sure that won't help, that env var is only used when running electron's rebuild script

---

We could maybe just keep the dual hash like this, and once it gets cached by hydra, we can easily compare the two.
