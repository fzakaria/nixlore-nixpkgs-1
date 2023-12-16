From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sat, 16 Dec 2023 22:22:57 +0000
Message-ID: <274692.c1858943139@nixpkgs.nixlore.dev>
In-Reply-To: <274692@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#issuecomment-1858943139
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make v28 work we need to convert the pname from kebab case to pascal case in the build script. Unfortunately this would break `iosevka-comfy`, which overrides iosevka to an earlier version.
