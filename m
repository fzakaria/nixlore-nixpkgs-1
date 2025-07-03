From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:03:30 +0000
Message-ID: <411958.c3031474178@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031474178
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and another remark/request in `nixos/modules/services/databases/postgresql.md` we already document our policy for keeping versions (which is slightly different from the standard nixpkgs procedure).

Can you please document the reasoning and desired workflow for beta releases (i.e. package in May, update in september, beta never reaches stable) there? I think it's quite good to have this written down in the manual and the rules being linkable (so I don't have to write the same explanation whenever someone asks me about it).
