From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 13:43:15 +0000
Message-ID: <420513.c3013137637@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3013137637
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there specific programs which reproduce this kind of failure? What is the invocation of those specific programs? Usually, the check phase and NixOS tests should reproduce this if it is a failure outside you're setup. Considering the kind of error you're getting, I'd check your hardware in case of something failing to work.
