From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 1.11.7 -> 2.0.6
Date: Thu, 13 Jun 2024 13:21:06 +0000
Message-ID: <307031.c2165657226@nixpkgs.nixlore.dev>
In-Reply-To: <307031@nixpkgs.nixlore.dev>
References: <307031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307031#issuecomment-2165657226
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to v2.0.6 for now. Version 2.1 is built using tauri 2 beta and I could not yet find out how to override [this dependency](https://github.com/NixOS/nixpkgs/blob/57d6973abba7ea108bac64ae7629e7431e0199b6/pkgs/development/tools/rust/cargo-tauri/default.nix#L20).
