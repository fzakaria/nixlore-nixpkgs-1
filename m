From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cisco Secure Client
Date: Sun, 12 Nov 2023 00:53:22 +0000
Message-ID: <265443.c1806962502@nixpkgs.nixlore.dev>
In-Reply-To: <265443@nixpkgs.nixlore.dev>
References: <265443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265443#issuecomment-1806962502
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an FHS for the extracted binaries before but then it failed silently. I didn't really investigate that approach any further, maybe there were files not included that the program was expecting, but can FHS environment even handle programs that might have a deep impact on the system ? I mean it is stated in the docs that it provides no security relevant protection from the host system but isn't it still running inside bwrap or something alike ?
