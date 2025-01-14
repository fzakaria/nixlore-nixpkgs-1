From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Tue, 14 Jan 2025 01:40:27 +0000
Message-ID: <373536.c2588580421@nixpkgs.nixlore.dev>
In-Reply-To: <373536@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#issuecomment-2588580421
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the update script to be less sensitive to filename changes. It now extracts everything up to the architecture ID then constructs URLs for x86/arm64. This pattern will make Darwin support easier.
