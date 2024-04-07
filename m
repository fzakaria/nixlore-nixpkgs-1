From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Sun, 07 Apr 2024 23:49:24 +0000
Message-ID: <302407.c2041650075@nixpkgs.nixlore.dev>
In-Reply-To: <302407@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#issuecomment-2041650075
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also don't use `rec { foo = bar; }`, use `(finalAttrs: { foo = finalAttrs.bar; })` instead.
