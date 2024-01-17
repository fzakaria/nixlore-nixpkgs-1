From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmt, nmd: turn into fixed-output derivations
Date: Wed, 17 Jan 2024 07:23:48 +0000
Message-ID: <281111.c1895225385@nixpkgs.nixlore.dev>
In-Reply-To: <281111@nixpkgs.nixlore.dev>
References: <281111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281111#issuecomment-1895225385
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy It avoids IFD for users of the libraries. E.g., in Home Manager.
