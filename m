From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: init at 2.10.1
Date: Thu, 21 Mar 2024 18:20:48 +0000
Message-ID: <291647.c2013226170@nixpkgs.nixlore.dev>
In-Reply-To: <291647@nixpkgs.nixlore.dev>
References: <291647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291647#issuecomment-2013226170
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the list of modules only works when a gallery is provided, see:
https://localai.io/models/

Thanks for the code example. I took it over to my working branch:
https://github.com/ck3d/nix-local-ai/blob/work/local-ai/default.nix#L361
