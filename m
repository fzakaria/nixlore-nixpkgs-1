From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meson (on NixOS-WSL)
Date: Tue, 15 Jul 2025 05:26:28 +0000
Message-ID: <423932.c3072020085@nixpkgs.nixlore.dev>
In-Reply-To: <423932@nixpkgs.nixlore.dev>
References: <423932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423932#issuecomment-3072020085
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clock skew is unfortunately very common on WSL. https://github.com/microsoft/WSL/issues/11790
