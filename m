From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Sun, 15 Sep 2024 12:30:35 +0000
Message-ID: <341921.c2351571787@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2351571787
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a ride...
This PR is now ready according to me.
The only failures remaining are limited to `x86_64-darwin` and are caused by `sentence-transformers` being broken. It should be fixed by #341872.
