From: "dpomykala" <dpomykala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vimPlugins.avante-nvim_0.0.23_=E2=86=92_lat?= =?utf-8?q?est_revision?=
Date: Sat, 10 May 2025 12:23:58 +0000
Message-ID: <405588.c2868821402@nixpkgs.nixlore.dev>
In-Reply-To: <405588@nixpkgs.nixlore.dev>
References: <405588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405588#issuecomment-2868821402
X-GitHub-Login: dpomykala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttrei I have opened a PR, please take a look.

The latest release from the main branch is used both for the plugin and the Rust libs. The only problem I see is if the unreleased Rust libs (from the main branch) are considered unstable and could break something. When installed via lazy.nvim, I think it uses the main branch for the plugin, but fetches the most recently released libs. This is slightly different than what we are doing here.
