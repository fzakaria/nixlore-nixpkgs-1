From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix hardcoded modules path
Date: Fri, 09 Feb 2024 19:29:54 +0000
Message-ID: <286985.c1936487533@nixpkgs.nixlore.dev>
In-Reply-To: <286985@nixpkgs.nixlore.dev>
References: <286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286985#issuecomment-1936487533
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think there’s a need to revert this. My fix above has been merged, so now master has just swapped not working on NixOS Linux for not working on non-NixOS Linux. The other change can update from current state to make both work simultaneously.
