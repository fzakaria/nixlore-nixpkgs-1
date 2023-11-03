From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gomplate
Date: Fri, 03 Nov 2023 07:44:27 +0000
Message-ID: <264441.c1791997249@nixpkgs.nixlore.dev>
In-Reply-To: <264441@nixpkgs.nixlore.dev>
References: <264441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264441#issuecomment-1791997249
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Less than ideal workaround: `(gomplate.override { buildGoModule = buildGo120Module; })`
