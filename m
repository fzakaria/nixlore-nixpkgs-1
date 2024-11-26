From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: commix: No module named 'src.thirdparty.six.moves'
Date: Tue, 26 Nov 2024 09:28:19 +0000
Message-ID: <352878.c2500098261@nixpkgs.nixlore.dev>
In-Reply-To: <352878@nixpkgs.nixlore.dev>
References: <352878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352878#issuecomment-2500098261
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the proper fix would be to not vendorize modules.

- https://github.com/NixOS/nixpkgs/pull/359227
