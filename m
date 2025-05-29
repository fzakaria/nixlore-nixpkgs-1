From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.4.0 -> 0.5.0
Date: Thu, 29 May 2025 11:47:34 +0000
Message-ID: <411996.c2919161191@nixpkgs.nixlore.dev>
In-Reply-To: <411996@nixpkgs.nixlore.dev>
References: <411996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411996#issuecomment-2919161191
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully tested with:
```
bin/oniux curl -sSf https://check.torproject.org | grep -q "Congratulations. This browser is configured to use Tor." && printf PASS || printf FAIL; echo ": with oniux check.torproject.org"
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411996`
Commit: `15b55bec48d52f90ab9cb4a8f907feefe11ee519`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oniux
