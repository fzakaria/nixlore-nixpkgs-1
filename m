From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal-bin: init at 1.0.223
Date: Wed, 21 May 2025 07:13:16 +0000
Message-ID: <408724.c2896856157@nixpkgs.nixlore.dev>
In-Reply-To: <408724@nixpkgs.nixlore.dev>
References: <408724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408724#issuecomment-2896856157
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't you just wrap the asar file in `${electron}/bin/electron` to use a reasonably new version?
