From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Tue, 13 May 2025 13:35:37 +0000
Message-ID: <406734.c2876556221@nixpkgs.nixlore.dev>
In-Reply-To: <406734@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#issuecomment-2876556221
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running md2pdf still results in a segfault:
```bash
➜  nixpkgs git:(weasyprint) ./result/bin/md2pdf README.md output.pdf
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)
[1]    24748 segmentation fault  ./result/bin/md2pdf README.md output.pdf
```

I can probably make a wrapper to make the binary work, but importing this as a python module won't. Any ideas what to do?
