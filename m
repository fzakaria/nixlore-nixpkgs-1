From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs: sudo must be owned by uid 0 and have the setuid bit set
Date: Tue, 01 Oct 2024 15:24:15 +0000
Message-ID: <280281.c2386314056@nixpkgs.nixlore.dev>
In-Reply-To: <280281@nixpkgs.nixlore.dev>
References: <280281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280281#issuecomment-2386314056
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat unrelated but search results lead me here, so I'll drop a hint for future me and others. I had a service running as DynamicUser in systemd which produced an error like this.
