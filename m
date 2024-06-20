From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Thu, 20 Jun 2024 10:25:09 +0000
Message-ID: <304951.c2180336147@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2180336147
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't confirm that that worked. 

Using the latest nixos-unstable branch, I can see that the classpath file isn't there anymore, but no custom plugins are picked up. The log file doesn't even mention them, but it does load other bundled plugins. I tried deleting the entire cache in the home directory for the IDEs, but it doesn't change anything.
I tried RustRover, PyCharm, PHPStorm and IDEA Ultimate. The latter I even installed fresh without any settings.

Edit: My current theory is that 2024.1.3 only loads plugins described in "product-info.json", I'm testing this at the moment.
Edit2: Nope that didn't change anything.
