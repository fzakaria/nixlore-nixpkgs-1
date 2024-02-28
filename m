From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: searx systemd service has wrong executable name for default service package
Date: Wed, 28 Feb 2024 20:16:36 +0000
Message-ID: <292142.c1969830080@nixpkgs.nixlore.dev>
In-Reply-To: <292142@nixpkgs.nixlore.dev>
References: <292142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292142#issuecomment-1969830080
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, I just encountered this bug as well after I updated to the latest unstable branch.
I believe that a general migration from `searx` to `searxng` naming needs to be done to avoid these kind of issues in the future.
