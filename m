From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Thu, 04 Jan 2024 18:58:09 +0000
Message-ID: <273998.c1877607317@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1877607317
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flipping back through commits where Grafana was changed, I can get it to compile at Nixpkgs `cd723bf928f0b6c33c3d8e968b255074be3b4ce8`. That's the parent of this commit which made changes to the grafana derivation

https://github.com/NixOS/nixpkgs/commit/bff4a3526bd871d868a487a008ae47eec8869b3f
