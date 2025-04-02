From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headphones-toolbox: 0.0.5 -> 0.0.7
Date: Wed, 02 Apr 2025 17:50:39 +0000
Message-ID: <393404.c2773297742@nixpkgs.nixlore.dev>
In-Reply-To: <393404@nixpkgs.nixlore.dev>
References: <393404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393404#issuecomment-2773297742
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you remove `meta with lib` as well? (Just use `meta = {`)
