From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 14:52:35 +0000
Message-ID: <272380.c1858007160@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858007160
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent work! Gradle has always been a thorn in the side of nixpkgs.

I have a security-related question: what happens if a malicious contributor edits the "lockfile" so that it pulls in a malicious dependency? Ideally it should make the build fail.
