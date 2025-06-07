From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 16:41:28 +0000
Message-ID: <414776.c2952739491@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952739491
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  How would I list multiple URLs?

I don't think that is supported. The [variable](https://docs.pretalx.org/administrator/configure/#url) is just a simple string, it does not get expanded to a list.

Edit: What you are looking for could be custom domains, but that is not well documented. Looks like you can set that up from the event settings, but I'd imagine the nginx vhost would need to support the added domain. https://github.com/pretalx/pretalx/issues/1339

![Image](https://github.com/user-attachments/assets/69b84b26-8c53-4727-ad2f-c55d9aa6893b)
