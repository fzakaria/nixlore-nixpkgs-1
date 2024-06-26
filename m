From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Wed, 26 Jun 2024 08:52:20 +0000
Message-ID: <322202.c2191165187@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#issuecomment-2191165187
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`got` does indeed check and use the `VISUAL` and `EDITOR` envvars (see [`cvg/cvg.c`:275f](https://github.com/ThomasAdam/got-portable/blob/portable/cvg/cvg.c#L275-L277)), only its default editor is hardcoded, which I believe make sense to change for nixpkgs if people so desire.

How about continuing the conversation over on #322600, @eclairevoyant?
