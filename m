From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cisco Secure Client
Date: Sun, 12 Nov 2023 14:07:25 +0000
Message-ID: <265443.c1807139116@nixpkgs.nixlore.dev>
In-Reply-To: <265443@nixpkgs.nixlore.dev>
References: <265443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265443#issuecomment-1807139116
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but can FHS environment even handle programs that might have a deep impact on the system ? I mean it is stated in the docs that it provides no security relevant protection from the host system but isn't it still running inside bwrap or something alike ?

I don't know this particular software, but lots of things work fine in nixpkgs FHS envs.
