From: "francisek" <francisek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Sun, 11 Aug 2024 08:47:04 +0000
Message-ID: <330889.c2282679185@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2282679185
X-GitHub-Login: francisek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue. After stracing dbeaver, it looks like it could not find the libgtk-3.so.
After installing the libgtk-3-0 package on my debian, it starts like a charm.
