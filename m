From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Wed, 03 Jul 2024 09:46:40 +0000
Message-ID: <324253.c2205594723@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2205594723
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, my guess is wrong then.

From the log, it seems like a user config error instead of a Nixpkgs error:  You need to specify the sensor using `services.thinkfan.sensors` instead of relying on its default value.
