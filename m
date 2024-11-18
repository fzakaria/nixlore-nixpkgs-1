From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.2.2 -> 2024.2.5
Date: Mon, 18 Nov 2024 10:43:49 +0000
Message-ID: <355566.c2482655237@nixpkgs.nixlore.dev>
In-Reply-To: <355566@nixpkgs.nixlore.dev>
References: <355566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355566#issuecomment-2482655237
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@p-rintz honestly I think it's better to not create an alias. If in the future a plugin with the old name is created people would start installing that automatically or it wouldn't be available. If they changed it upstream, you have to adjust your configuration to the new definition.
