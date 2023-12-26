From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Tue, 26 Dec 2023 20:37:13 +0000
Message-ID: <269415.c1869761276@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1869761276
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It finally finished building and it works perfectly fine.
If anyone decides try to test this on their own be mindful you probably need to apply this commit (fc71dc9) before building, otherwise you'll get a error regarding the intel-media-sdk package and the whole build will fail.
