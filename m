From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-settings: add libraries to runpath
Date: Sun, 01 Dec 2024 17:49:04 +0000
Message-ID: <318131.c2510147181@nixpkgs.nixlore.dev>
In-Reply-To: <318131@nixpkgs.nixlore.dev>
References: <318131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318131#issuecomment-2510147181
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be preferable to add libXv to the runtime dependencies to get rid of the manual ${libXv}/lib?

It would be best if the program works without manually configuring the runpath or similar.
