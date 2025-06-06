From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Fri, 06 Jun 2025 23:19:19 +0000
Message-ID: <412880.r2906394939@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#pullrequestreview-2906394939
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets `versionCheckHook` working :)
Since we're setting the version based on `src.tag`, it won't help against a stale hash, but I still think it's a good idea to include it.
