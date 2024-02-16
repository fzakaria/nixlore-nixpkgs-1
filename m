From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 1.8.3 -> 1.9.7
Date: Fri, 16 Feb 2024 11:16:51 +0000
Message-ID: <289206.c1948205442@nixpkgs.nixlore.dev>
In-Reply-To: <289206@nixpkgs.nixlore.dev>
References: <289206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289206#issuecomment-1948205442
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs manual intervention: https://dnsdist.org/upgrade_guide.html

Using `h2o` is disabled by default now and must be enabled by a configure flag (alternatively use nghttp2).
