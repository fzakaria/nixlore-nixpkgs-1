From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Workflow security fixes
Date: Sat, 26 Oct 2024 20:33:41 +0000
Message-ID: <351446.c2439728807@nixpkgs.nixlore.dev>
In-Reply-To: <351446@nixpkgs.nixlore.dev>
References: <351446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351446#issuecomment-2439728807
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse No need to, the private key couldn't be leaked, while the tokens generated from it are revoked after the workflow completes, and if something went wrong in 1 hour at the latest.
