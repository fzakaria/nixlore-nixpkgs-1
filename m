From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 8.0.14 -> 8.4.0
Date: Wed, 27 Nov 2024 12:27:10 +0000
Message-ID: <358033.c2503749000@nixpkgs.nixlore.dev>
In-Reply-To: <358033@nixpkgs.nixlore.dev>
References: <358033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358033#issuecomment-2503749000
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this builds, we need to get rid of explicit llvmPackages_18 since llvmPackages now points to 19
