From: "artav4" <artav4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/k5yns4jmlvmd8f5f331z5ck577a75z3k-check-sshd-config.drv' failed with exit code 1
Date: Fri, 01 Dec 2023 18:49:53 +0000
Message-ID: <271434.c1836612609@nixpkgs.nixlore.dev>
In-Reply-To: <271434@nixpkgs.nixlore.dev>
References: <271434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271434#issuecomment-1836612609
X-GitHub-Login: artav4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, so after posting this message I know it is from the sshd config (seems logical now), it was brought by the fact that I put in my config the option `services.openssh.listenAddresses` with some addresses but no ports (the port was defined with the option `ports`) and I also had an error when removing port and assigning it to listen addresses, now if I want to listen to all ipv6 addresses, I have to put "::" into square brackets (i. e. "[::]").
