From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sun, 11 Feb 2024 15:20:43 +0000
Message-ID: <287611.r1874382722@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#pullrequestreview-1874382722
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. Couple things I'd change or would suggest doing if possible in addition to what I already mentioned but looks fine otherwise.

(Also in a future PR, I'd really love to consolidate these three kdc modules into one and reduce a lot of the code duplication and make it easier to see what the actual differences between the two implementations are, for example for the ACL files construction... this has already bugged me last time I touched this)
