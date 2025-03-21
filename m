From: "freddydumont" <freddydumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aider-chat_0.75.2_=E2=86=92_0.77.1?=
Date: Fri, 21 Mar 2025 17:08:41 +0000
Message-ID: <391904.c2743966107@nixpkgs.nixlore.dev>
In-Reply-To: <391904@nixpkgs.nixlore.dev>
References: <391904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391904#issuecomment-2743966107
X-GitHub-Login: freddydumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the tree-sitter dependencies were changed upstream: https://github.com/Aider-AI/aider/commit/cf089abb64095b794cb284bcec6e3188a113be7f.

It now depends on https://github.com/Goldziher/tree-sitter-language-pack/ which doesn't appear to be in nixpkgs.

I tried updating aider locally but I'm not quite sure how to proceed with the tree-sitter dependencies.
