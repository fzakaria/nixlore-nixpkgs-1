From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folio: init at 24.05
Date: Mon, 11 Mar 2024 11:51:22 +0000
Message-ID: <294797.c1988262937@nixpkgs.nixlore.dev>
In-Reply-To: <294797@nixpkgs.nixlore.dev>
References: <294797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294797#issuecomment-1988262937
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-294797]$ results/folio/bin/com.toolstack.Folio
Segmentation fault: 11
```

Doesn't work on Darwin. Probably GNOME is required to run the app?
