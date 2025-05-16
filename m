From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: Automatically label CI changes for backport to 25.05
Date: Fri, 16 May 2025 21:31:46 +0000
Message-ID: <407703.c2887711240@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703#issuecomment-2887711240
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be easier to just make the backports from the original PR? It seems like this makes extra work since you'll need to merge the 25.05 backport, and then the 24.11 one only after 25.05 is merged (since it only gets created then).
