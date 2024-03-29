From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some displays not recognized anymore after update
Date: Fri, 29 Mar 2024 13:29:11 +0000
Message-ID: <299944.c2027246826@nixpkgs.nixlore.dev>
In-Reply-To: <299944@nixpkgs.nixlore.dev>
References: <299944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299944#issuecomment-2027246826
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try setting `hardware.nvidia.modesetting.enable = true;`?
