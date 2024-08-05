From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix-agent2: allow build on unix, zabbix-agent: allow build on unix
Date: Mon, 05 Aug 2024 18:39:43 +0000
Message-ID: <332494.c2269677878@nixpkgs.nixlore.dev>
In-Reply-To: <332494@nixpkgs.nixlore.dev>
References: <332494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332494#issuecomment-2269677878
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update: Although `zabbix-agent2` works on macOS, officially zabbix supports only `agent` (not `agent2`) for macOS. (https://www.zabbix.com/requirements)

I tested `zabbix-agent` for macOS as well and this supports a bit more metrics. Therefore this PR includes now both agents for `unix`
