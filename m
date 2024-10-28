From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-rs: init at 0.0.3
Date: Mon, 28 Oct 2024 18:27:28 +0000
Message-ID: <345863.c2442324339@nixpkgs.nixlore.dev>
In-Reply-To: <345863@nixpkgs.nixlore.dev>
References: <345863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345863#issuecomment-2442324339
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like darwin needs some extra libraries for the program to compile. You could either mark it as broken on darwin, or try to fix it up. I'm not too familiar with it, but there should be plenty of people to ping if you need any help :)
