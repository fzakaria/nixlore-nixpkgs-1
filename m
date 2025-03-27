From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Thu, 27 Mar 2025 02:23:48 +0000
Message-ID: <393512.c2756294633@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#issuecomment-2756294633
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the older packages so they can still build. `meta.knownVulnerabilities` will prevent them from being evaluated in CI though. Removing them entirely could be an option, seeing as they have already been removed on the Linux side in cd0ef8b.
