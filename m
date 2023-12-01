From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 04:05:45 +0000
Message-ID: <271347.c1835422817@nixpkgs.nixlore.dev>
In-Reply-To: <271347@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#issuecomment-1835422817
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sontek almost done

you should also add 
 - `meta.mainProgram` attribute ( eg `mainProgram = "snowmachine";` ) inside `meta` attribute set
 - and consider adding yourself as maintainer, one commit to add yourself to `maintainers/maintainer-list.nix` and one commit to add/make yourself a contributor to showmachine
