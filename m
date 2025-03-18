From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: Support multiple FRP instances / arbitrary config path
Date: Tue, 18 Mar 2025 23:06:33 +0000
Message-ID: <338277.c2734923731@nixpkgs.nixlore.dev>
In-Reply-To: <338277@nixpkgs.nixlore.dev>
References: <338277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338277#issuecomment-2734923731
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off-topic
@crabdancing  it does provide external files by using the include directive, and after that you hit another issue which I opened a ticket for, how to provide acess to secret file to dynamicUser. A poor solution would be to make it world readable :)

https://github.com/NixOS/nixpkgs/issues/391108
