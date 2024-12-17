From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tremor-rs
Date: Tue, 17 Dec 2024 13:52:43 +0000
Message-ID: <365909.c2548520292@nixpkgs.nixlore.dev>
In-Reply-To: <365909@nixpkgs.nixlore.dev>
References: <365909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365909#issuecomment-2548520292
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the fix is really simple: nuke `#![deny(warnings)]`
