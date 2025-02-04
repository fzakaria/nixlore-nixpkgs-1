From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: drop and replace with alias to pkgs.tailwindcss
Date: Tue, 04 Feb 2025 21:04:13 +0000
Message-ID: <364323.c2635072538@nixpkgs.nixlore.dev>
In-Reply-To: <364323@nixpkgs.nixlore.dev>
References: <364323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364323#issuecomment-2635072538
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tailwind` seems to be a deprecated alias, as the 4.0.0 update to tailwind(with the new rust-based CLI) drops the alias entirely. I don't think this is an issue.
