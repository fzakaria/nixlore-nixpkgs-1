From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add support for experimental features
Date: Thu, 15 Feb 2024 00:18:30 +0000
Message-ID: <280554.c1945133578@nixpkgs.nixlore.dev>
In-Reply-To: <280554@nixpkgs.nixlore.dev>
References: <280554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280554#issuecomment-1945133578
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using a flake similar to [this](https://github.com/tauri-apps/tauri/discussions/8426#discussioncomment-8268622) to enable WebRTC for Tauri v2 (via `webkitgtk_4_1`), and it'd be cool to avoid rebuilds.
