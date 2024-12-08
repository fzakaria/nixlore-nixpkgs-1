From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 08 Dec 2024 14:19:12 +0000
Message-ID: <354755.c2526030304@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-2526030304
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just loaded the changes, both `clangd` and `clang-format` seem to work, I'll report back if I find an issue. Thank you!

Regarding an overall better / "correct" approach, ideally you could work with `clangd` upstream to figure out a proper solution. FWIW they were very helpful in my bugreports. But I guess someone would need to analyze the situation on Nix side and approach them with a clear description of the situation and what Nix needs... I can chime in especially with the arm compilation side, but lack a general in-depth insight.
