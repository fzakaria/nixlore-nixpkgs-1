From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anydesk: missing libgtk libraries
Date: Sun, 29 Jun 2025 07:47:57 +0000
Message-ID: <417513.c3016385845@nixpkgs.nixlore.dev>
In-Reply-To: <417513@nixpkgs.nixlore.dev>
References: <417513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417513#issuecomment-3016385845
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. My fault

I had forgotten I'd overridden my install of anydesk to fix to an older version that was working during an earlier incident of anydesk being  broken. Removing the override and using the new version 7 binary provided in 25.05 worked fine.
