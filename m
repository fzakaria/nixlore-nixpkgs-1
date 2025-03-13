From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt-cli: 0.3.2 -> 0.4.0
Date: Thu, 13 Mar 2025 14:46:49 +0000
Message-ID: <388995.c2721526305@nixpkgs.nixlore.dev>
In-Reply-To: <388995@nixpkgs.nixlore.dev>
References: <388995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388995#issuecomment-2721526305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still broken?

I don't think so:
```
nixpkgs on  gpt-cli [$] took 19s
❯ nix eval .#gpt-cli.meta.changelog
"https://github.com/kharvd/gpt-cli/releases/tag/v0.4.0"
```
