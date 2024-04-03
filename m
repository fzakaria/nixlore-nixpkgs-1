From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Wed, 03 Apr 2024 09:13:49 +0000
Message-ID: <281710.c2034004579@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2034004579
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeorin Yes, this was the problem. Thank you!

i removed the workaround described [here](https://github.com/web-eid/web-eid-app/issues/317#issuecomment-2031359134) and updated the [tested procedure](https://github.com/NixOS/nixpkgs/issues/300435#issuecomment-2031347771).
