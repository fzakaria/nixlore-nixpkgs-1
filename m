From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Fri, 10 Jan 2025 09:26:41 +0000
Message-ID: <341086.c2582163929@nixpkgs.nixlore.dev>
In-Reply-To: <341086@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#issuecomment-2582163929
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I have bumped `polkit` up to `propagatedBuildInputs`, this at least fixes the waybar build, but should in theory fix the rest as well.
