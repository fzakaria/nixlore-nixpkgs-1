From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sun, 05 May 2024 15:54:41 +0000
Message-ID: <306216.c2094859068@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#issuecomment-2094859068
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the suggested changes:
- squashed everything into two commits
- using upstream service file
- using `substituteInPlace` to patch the `Exec` path
- using `--replace-fail` in every other occurrence of `substituteInPlace`
