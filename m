From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.18.6 -> 4.19.1, ldb: 2.7.2 -> 2.8.0
Date: Sun, 15 Oct 2023 14:50:02 +0000
Message-ID: <261079.c1763413257@nixpkgs.nixlore.dev>
In-Reply-To: <261079@nixpkgs.nixlore.dev>
References: <261079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261079#issuecomment-1763413257
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now I see. It is provided by `ldb` which is still at 2.7.2 and needs a bump to 2.8.0 to make it build again.
