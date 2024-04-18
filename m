From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Thu, 18 Apr 2024 16:58:49 +0000
Message-ID: <304029.c2064562017@nixpkgs.nixlore.dev>
In-Reply-To: <304029@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#issuecomment-2064562017
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `rev = "v${finalAttrs.version}"`
