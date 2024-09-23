From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall.service failure on upgrade
Date: Mon, 23 Sep 2024 16:25:54 +0000
Message-ID: <343533.c2368781884@nixpkgs.nixlore.dev>
In-Reply-To: <343533@nixpkgs.nixlore.dev>
References: <343533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343533#issuecomment-2368781884
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It returns `CONFIG_IP_NF_MATCH_RPFILTER=m`.

I have the same thing

Try it:
```
  networking.firewall.checkReversePath = true/false;
```
