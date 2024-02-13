From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dnss
Date: Tue, 13 Feb 2024 16:55:53 +0000
Message-ID: <281194.c1942003804@nixpkgs.nixlore.dev>
In-Reply-To: <281194@nixpkgs.nixlore.dev>
References: <281194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281194#issuecomment-1942003804
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devvythelopper Upstream has system services. Is there a need to include these modules (services) within this package? I would prefer not to include them if there is no need, because `ddns` is not actively developed and has not released a single stable version yet.
