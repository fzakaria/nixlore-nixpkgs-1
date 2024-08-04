From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Sun, 04 Aug 2024 14:14:04 +0000
Message-ID: <328747.c2267558768@nixpkgs.nixlore.dev>
In-Reply-To: <328747@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#issuecomment-2267558768
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient said:
> @sudoforge I am not sure why, but I was able to get it loaded by commenting out `mdformat-gfm`

okay... this is weird. i can confirm that removing `mdformat-gfm` makes `mdformat-gfm-alerts` show up in the `--help` output:

```
➜ mdformat --help | rg plugins
Installed plugins: mdformat_gfm_alerts: 1.0.1
```

... but now `mdformat-tables` isn't loaded.
