From: "mathjiajia" <mathjiajia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add patch to fix `$PATH` for nix-darwin
Date: Tue, 05 Nov 2024 22:53:07 +0000
Message-ID: <352666.c2458318422@nixpkgs.nixlore.dev>
In-Reply-To: <352666@nixpkgs.nixlore.dev>
References: <352666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352666#issuecomment-2458318422
X-GitHub-Login: mathjiajia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my workflow: if one install MacTeX manually, then TeX will not be in PATH
