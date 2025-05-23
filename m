From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrysalis: init module
Date: Fri, 23 May 2025 18:48:48 +0000
Message-ID: <410253.r2865404861@nixpkgs.nixlore.dev>
In-Reply-To: <410253@nixpkgs.nixlore.dev>
References: <410253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410253#pullrequestreview-2865404861
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also add a `package` option, so that users, if they wanna override, would override `programs.chrysalis.package` directly instead of using an overlay.
