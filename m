From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 16:02:59 +0000
Message-ID: <355785.c2479311247@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2479311247
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the config and script ones (the only unresolved ones I think), I don't think I understand how to apply them and it's too late at night right now. I'll take a closer look at those later, maybe tomorrow.

I [think I resolved](https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844098452) the script one, using wrapProgram's --run flag as requested. I'll take a look at separating the default config now.
