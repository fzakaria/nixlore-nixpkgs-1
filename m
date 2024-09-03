From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.soap: fix tests
Date: Tue, 03 Sep 2024 14:10:21 +0000
Message-ID: <339227.c2326629576@nixpkgs.nixlore.dev>
In-Reply-To: <339227@nixpkgs.nixlore.dev>
References: <339227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339227#issuecomment-2326629576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol just noticed, 24.05 has `doCheck = false;`, so we're good there. Personally, I don't think it's worth the effort to backport all relevant commits (excluding the libxml parts that are probably not relevant). wdyt?
