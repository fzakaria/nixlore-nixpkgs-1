From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.angr: fix optional dependencies
Date: Fri, 28 Mar 2025 21:50:13 +0000
Message-ID: <393834.c2762637608@nixpkgs.nixlore.dev>
In-Reply-To: <393834@nixpkgs.nixlore.dev>
References: <393834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393834#issuecomment-2762637608
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See both of these optional dependencies:
- `angrdb`: https://github.com/angr/angr/blob/c0c83ad6bd4a6f25c4b53f540798677e44cae0ff/pyproject.toml#L54
- `unicorn`: https://github.com/angr/angr/blob/c0c83ad6bd4a6f25c4b53f540798677e44cae0ff/pyproject.toml#L72
