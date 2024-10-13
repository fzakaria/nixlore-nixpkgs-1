From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Sun, 13 Oct 2024 21:47:50 +0000
Message-ID: <346219.c2409142983@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2409142983
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at least now no nginx related stuff is configured. But since freshrss requires php-fpm no webserver is running... (which is needed)

`services.httpd.*` might be used as well. But I have never tested this.

I recommend using `nginx`. It uses the smallest amount of resources. (If come up with the idea to use it without any "additional" software: that is not possible.)
