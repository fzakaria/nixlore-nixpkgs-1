From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Fri, 25 Oct 2024 08:44:23 +0000
Message-ID: <351093.c2437231691@nixpkgs.nixlore.dev>
In-Reply-To: <351093@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#issuecomment-2437231691
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, you replaced it with the throw directly in place. That's probably not a good idea, the throw should be conditional on `allowAliases`.
