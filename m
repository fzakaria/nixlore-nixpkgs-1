From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: 1.2.3 --> 1.3.2
Date: Tue, 26 Nov 2024 15:52:47 +0000
Message-ID: <358571.c2501227400@nixpkgs.nixlore.dev>
In-Reply-To: <358571@nixpkgs.nixlore.dev>
References: <358571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358571#issuecomment-2501227400
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358571`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- labelle
- labelle.dist
```
labelle> Executing pythonRuntimeDepsCheck
labelle> Checking runtime dependencies for labelle-1.3.2-py3-none-any.whl
labelle>   - pillow<11,>=8.1.2 not satisfied by version 11.0.0
```
