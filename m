From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-browser: init at 117.0.5938.157
Date: Tue, 07 Nov 2023 14:12:22 +0000
Message-ID: <261718.c1798604110@nixpkgs.nixlore.dev>
In-Reply-To: <261718@nixpkgs.nixlore.dev>
References: <261718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261718#issuecomment-1798604110
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error trying to run `thorium-shell`:
```bash
$out/bin/..thorium-shell-wrapped-wrapped: line 3: /opt/chromium.org/thorium/thorium_shell: No such file or directory
```
which is caused by a reference to `/opt/[...]` in the relevant file. I don't know enough about the package structure to fix it right now but I'm assuming there's something missing from the `substituteInPlace` blocks in `installPhase`.
