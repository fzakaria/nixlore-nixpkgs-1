From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: fix com.google.Chrome.desktop
Date: Sun, 18 May 2025 09:12:02 +0000
Message-ID: <407964.c2888875630@nixpkgs.nixlore.dev>
In-Reply-To: <407964@nixpkgs.nixlore.dev>
References: <407964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407964#issuecomment-2888875630
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JohnRTitor How about just merge this first and then consider removal in a separate PR? It's better than having a broken one.

Sure, could you create a PR removing old desktop file? 

It's breaking I know, and that should not be present in 25.05. Since 25.05 has already been branched off, it's fine to make a PR to master. Just add it to a 25.11 release notes.
