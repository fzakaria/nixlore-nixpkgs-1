From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:34:47 +0000
Message-ID: <353158.c2453041856@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453041856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I don’t think we need to concern ourselves too much with people pinning an old Nixpkgs to get EOL software, they’re not going to get fixes for the *next* CVE anyway…

But we could also just bump it on the release branch after branch‐off. (Edit: I guess that’s what you were proposing avoiding because of people pinning old unstable versions.)
