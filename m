From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshd-openpgp-auth: init at 0.3.0
Date: Thu, 07 Mar 2024 20:24:18 +0000
Message-ID: <292863.c1984362931@nixpkgs.nixlore.dev>
In-Reply-To: <292863@nixpkgs.nixlore.dev>
References: <292863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292863#issuecomment-1984362931
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to verify the build succeeds on all platforms, so:

@ofborg build ssh-openpgp-auth

@ofborg build sshd-openpgp-auth
