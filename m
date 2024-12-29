From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 16:09:54 +0000
Message-ID: <368924.c2564769910@nixpkgs.nixlore.dev>
In-Reply-To: <368924@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#issuecomment-2564769910
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just changed a little thing with the substitueInPlace command.
After thinking about it I thought it best to use --replace-fail as the plugin won't work if no changes are made by the command
