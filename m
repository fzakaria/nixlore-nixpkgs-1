From: "discapes" <discapes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 06:52:49 +0000
Message-ID: <274554.c2208246288@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2208246288
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/48839377/f1b42495-e69b-442d-bcd0-e9006ededa31)
@gepbird Same issue here. Took me a while to figure out I needed to add the schema to XDG_DATA_DIRS, so I'm really wondering why it didn't help.
