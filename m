From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A gap between the window title and the window content in Firefox on Plasma 6
Date: Fri, 16 May 2025 17:04:49 +0000
Message-ID: <407428.c2887260239@nixpkgs.nixlore.dev>
In-Reply-To: <407428@nixpkgs.nixlore.dev>
References: <407428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407428#issuecomment-2887260239
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox shouldn't even have a native/server-side bar, just the grabbable tabbar, could you make sure you don't have any windowrules for firefox. If it persists, you could set "no titlebar and frame", but it should pick that up automatically.
