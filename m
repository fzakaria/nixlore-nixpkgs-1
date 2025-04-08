From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.linien-common: fix build
Date: Tue, 08 Apr 2025 16:12:42 +0000
Message-ID: <397157.c2786974419@nixpkgs.nixlore.dev>
In-Reply-To: <397157@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157#issuecomment-2786974419
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, that's a lot of rebuilds. I thought by keeping the default for `runtimeNumpy` I'd avoid that but clearly that's wrong 😅
