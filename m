From: "otisdog8" <otisdog8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Thu, 22 Jan 2026 06:45:09 +0000
Message-ID: <416165.c3782792547@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#issuecomment-3782792547
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ate my config also... The fundamental issue here is this is definitely a breaking change, since it overwrote the config I had saved in my filesystem. What should instead happen based on stateVersion is the new behavior should be disabled entirely.
edit: I'd also support reverting until this can be done correctly
