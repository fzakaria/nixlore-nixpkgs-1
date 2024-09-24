From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma[56]: SDDM wayland session with no home requires `/bin/bash` (LDAP issue)
Date: Tue, 24 Sep 2024 11:28:35 +0000
Message-ID: <344185.c2370998305@nixpkgs.nixlore.dev>
In-Reply-To: <344185@nixpkgs.nixlore.dev>
References: <344185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344185#issuecomment-2370998305
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably work around this by enabling `services.envfs`.
