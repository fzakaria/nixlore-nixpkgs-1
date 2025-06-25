From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: fix XDG desktop portal binary location
Date: Wed, 25 Jun 2025 17:50:56 +0000
Message-ID: <419948.c3005656932@nixpkgs.nixlore.dev>
In-Reply-To: <419948@nixpkgs.nixlore.dev>
References: <419948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419948#issuecomment-3005656932
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't this use lib.getExe' ?

The problem isn't the binary name, it's that it is located in `/libexec` instead of `/bin`
