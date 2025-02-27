From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: changing `stateDir` makes service unable to start
Date: Thu, 27 Feb 2025 19:43:48 +0000
Message-ID: <385595.c2688952895@nixpkgs.nixlore.dev>
In-Reply-To: <385595@nixpkgs.nixlore.dev>
References: <385595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385595#issuecomment-2688952895
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't need access to your machine to reproduce, but thank you for the offer. I tried removing the trailing slash from the line where you set `stateDir`, and that seemed to fix it in my test vm, please try that and see if it works!

~~Edit: that fixed one problem but seems to have caused another. Looking into this more.~~

Edit 2: ignore previous note, please just try removing the trailing slash and restarting the service, which allows the service to start for me.
