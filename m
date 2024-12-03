From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dt overlay filter globbing
Date: Tue, 03 Dec 2024 08:07:05 +0000
Message-ID: <361336.c2513811376@nixpkgs.nixlore.dev>
In-Reply-To: <361336@nixpkgs.nixlore.dev>
References: <361336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361336#issuecomment-2513811376
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what a good solution is, to be honest. The old solution relied on a bash `"${dtb/$filter/}" == "$dtb"` check, which works in _really_ funky ways.
