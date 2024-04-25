From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz+derivatives: Implement NIXOS_OZONE_WL
Date: Thu, 25 Apr 2024 11:50:07 +0000
Message-ID: <306282.c2076998839@nixpkgs.nixlore.dev>
In-Reply-To: <306282@nixpkgs.nixlore.dev>
References: <306282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306282#issuecomment-2076998839
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnouvean Yeah it's the same "magic param string" used for every electron app. It also reverts from the C wrapper to the bash wrapper, but it's electron so startup speed shouldn't be much of a concern! 😄
