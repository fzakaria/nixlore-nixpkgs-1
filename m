From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: bind /etc/dconf
Date: Thu, 09 Jan 2025 16:35:14 +0000
Message-ID: <369279.c2580760297@nixpkgs.nixlore.dev>
In-Reply-To: <369279@nixpkgs.nixlore.dev>
References: <369279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369279#issuecomment-2580760297
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does cosmic need an FHS wrapper? Isn't it open-source?
Also, this change broke steam, it'd be nice to add a NixOS test for this case.
