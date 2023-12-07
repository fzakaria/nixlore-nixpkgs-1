From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: 3.63.1 -> 3.63.4
Date: Thu, 07 Dec 2023 00:33:57 +0000
Message-ID: <272567.c1843940050@nixpkgs.nixlore.dev>
In-Reply-To: <272567@nixpkgs.nixlore.dev>
References: <272567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272567#issuecomment-1843940050
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a problem with this update specifically, but I'm having trouble testing the binary.

```
[nix-shell:~/.cache/nixpkgs-review/pr-272567]$ nix run nixpkgs#trufflehog github
2023-12-07T01:28:45+01:00       error   trufflehog      error occurred with trufflehog updater 🐷       {"error": "cannot move binary (exit status 1)"}
```

It seems to work with the `--no-update` flag, but I would consider this a broken package.
