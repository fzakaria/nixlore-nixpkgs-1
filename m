From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: First application launched from task manager after rebuild crashes
Date: Fri, 15 Mar 2024 12:27:17 +0000
Message-ID: <296051.c1999560642@nixpkgs.nixlore.dev>
In-Reply-To: <296051@nixpkgs.nixlore.dev>
References: <296051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296051#issuecomment-1999560642
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this started happening on Plasma 6. When it happens for me, I just run `plasmashell --replace & disown`, which resolves it. I haven't been able to single out what exactly is causing it.
