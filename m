From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-full
Date: Mon, 24 Mar 2025 18:28:53 +0000
Message-ID: <392771.c2749056420@nixpkgs.nixlore.dev>
In-Reply-To: <392771@nixpkgs.nixlore.dev>
References: <392771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392771#issuecomment-2749056420
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple, the .pc from the upstream install script overwrites ours. PR to fix #392810
