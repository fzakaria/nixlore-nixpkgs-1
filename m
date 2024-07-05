From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Fri, 05 Jul 2024 19:36:35 +0000
Message-ID: <323133.c2211331347@nixpkgs.nixlore.dev>
In-Reply-To: <323133@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#issuecomment-2211331347
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any dependencies of something that's cached would also end up cached, barring license restrictions and brokenness and so on.
Anyway, I overrode it in my own config, just pointing it out.
