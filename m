From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Sun, 17 Mar 2024 20:09:36 +0000
Message-ID: <293326.c2002601888@nixpkgs.nixlore.dev>
In-Reply-To: <293326@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#issuecomment-2002601888
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review. :-)

You need to specify a config directory. Try running it with "~/.config/technitium-dns-server/" as argument:
~~~
./result/bin/technitium-dns-server ~/.config/technitium-dns-server/
~~~

I've deleted the unnecessary files and expanded meta!
