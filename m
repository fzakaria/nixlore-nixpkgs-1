From: "kquote03" <kquote03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After update to 23.11 audio input exhibits weird behaviour
Date: Wed, 10 Jan 2024 06:43:03 +0000
Message-ID: <275431.c1884277851@nixpkgs.nixlore.dev>
In-Reply-To: <275431@nixpkgs.nixlore.dev>
References: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-1884277851
X-GitHub-Login: kquote03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More logs in journalctl
```
Jan 10 10:39:38 knix pipewire[3278]: pw.core: 0x55681eb51d80: error -12 for resource 3: Cannot allocate memory
Jan 10 10:39:38 knix pipewire[3278]: mod.client-node: 0x55681ed94b00: error seq:1744 -12 (Cannot allocate memory)
Jan 10 10:39:38 knix pipewire[3278]: pw.core: 0x55681eb51d80: error -12 for resource 3: Cannot allocate memory
Jan 10 10:39:38 knix pipewire[3278]: mod.client-node: 0x55681ed94b00: error seq:1770 -12 (Cannot allocate memory)
```
