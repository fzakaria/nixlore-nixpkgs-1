From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-tui: 0.5.0 -> 0.6.1
Date: Sun, 07 Apr 2024 13:42:46 +0000
Message-ID: <298320.c2041476063@nixpkgs.nixlore.dev>
In-Reply-To: <298320@nixpkgs.nixlore.dev>
References: <298320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298320#issuecomment-2041476063
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately ofborg purposefully never flags failing builds in red, but in a non-committal gray:
![image](https://github.com/NixOS/nixpkgs/assets/12595971/a26c23f3-a768-4f66-9600-5f0d8b77a2b1)

If you click on "details" you eventually get this link https://logs.ofborg.org/?key=nixos/nixpkgs.298320&attempt_id=bea7e3f4-82ac-4a0d-8f45-c34ac0d3f152 which shows the failing build log
