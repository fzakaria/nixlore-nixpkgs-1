From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zed-editor_0.189.5_=E2=86=92_0.190.4?=
Date: Thu, 12 Jun 2025 08:44:14 +0000
Message-ID: <415962.c2965683815@nixpkgs.nixlore.dev>
In-Reply-To: <415962@nixpkgs.nixlore.dev>
References: <415962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415962#issuecomment-2965683815
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Zed 0.190.4 [requires features](https://github.com/zed-industries/zed/pull/32136#discussion_r2142086199) only available in Rust 1.87+, the update is blocked until #407444 reaches master. Also means 0.190+ won't be backported to NixOS 25.05 (which will stay on Rust 1.86).
