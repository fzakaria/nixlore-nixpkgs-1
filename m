From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Thu, 16 Jan 2025 17:33:50 +0000
Message-ID: <374138.c2596320874@nixpkgs.nixlore.dev>
In-Reply-To: <374138@nixpkgs.nixlore.dev>
References: <374138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374138#issuecomment-2596320874
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream [lists](https://github.com/NetTech2001/netbox-interface-synchronization/blob/15cee0d6c9ccac87cb902bd3a0370c571a6cb2be/setup.py#L15) `attrs` as a dependency, but it doesn't seem to actually be used so it's probably fine

It works without attrs... I created https://github.com/NetTech2001/netbox-interface-synchronization/issues/12 to find out, if there is a broken feature I couldn't find yet...
