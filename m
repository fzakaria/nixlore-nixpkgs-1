From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] linuxPackages.apfs: 0.3.8 -> 0.3.9
Date: Thu, 30 May 2024 00:49:50 +0000
Message-ID: <315747.c2138475762@nixpkgs.nixlore.dev>
In-Reply-To: <315747@nixpkgs.nixlore.dev>
References: <315747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315747#issuecomment-2138475762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build linux.passthru.tests
@ofborg build linux_4_19.passthru.tests
@ofborg build linux_6_9.passthru.tests
