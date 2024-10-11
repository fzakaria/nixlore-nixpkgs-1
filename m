From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea 1.22.2 -> 1.22.3
Date: Fri, 11 Oct 2024 17:03:16 +0000
Message-ID: <347522.c2407807604@nixpkgs.nixlore.dev>
In-Reply-To: <347522@nixpkgs.nixlore.dev>
References: <347522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347522#issuecomment-2407807604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading https://github.com/go-gitea/gitea/commit/4d0547e07c17e76721d8d39ee089fd82f0ddcbae correctly, the scope check of tokens for ~all resources is broken, correct?

Half of the hunks fail when trying to apply this onto 1.21 on 24.05, so I'm inclined to just mark it as insecure there. Wdyt @techknowlogick 

cc @NixOS/security
