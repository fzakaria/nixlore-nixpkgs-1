From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Fri, 22 Aug 2025 13:22:28 +0000
Message-ID: <399463.c3214370422@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-3214370422
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] Is it possible to define the plugins with their dependencies?

I'm not too sure, this part is untested. I will try to look into it next week.

> Is there a reason you extract it from the RPM?

We mainly have RockyLinux hosts monitored by CheckMK and wanted to ensure parity with their agents. The initial rpm source was also our own CheckMK instance and not upstream (to enable agent bakery integrations, however we don't have a license due to other issues yet).
