From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vitetris: fix build on macOS by adding -Wno-implicit-int flag
Date: Fri, 26 Apr 2024 08:53:42 +0000
Message-ID: <306591.r2024488533@nixpkgs.nixlore.dev>
In-Reply-To: <306591@nixpkgs.nixlore.dev>
References: <306591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306591#pullrequestreview-2024488533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `platforms = lib.platforms.unix;`, otherwise ofBorg won't run (so I don't know if it builds or not) and nixos-search will show misleading information
