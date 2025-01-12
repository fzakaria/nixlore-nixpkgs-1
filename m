From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 19:52:51 +0000
Message-ID: <373201.c2585895108@nixpkgs.nixlore.dev>
In-Reply-To: <373201@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#issuecomment-2585895108
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that there is option `nixpkgs.flake.sources` that tries to hold similar information as the option that you want to add, `nixpkgs.source`, maybe we want to deprecate it/change it/reuse it? doesn't look like it's used anywhere else in nixos module system except that file where is declared.
