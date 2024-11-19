From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxguitar: fix start script
Date: Tue, 19 Nov 2024 16:16:12 +0000
Message-ID: <357246.c2486157921@nixpkgs.nixlore.dev>
In-Reply-To: <357246@nixpkgs.nixlore.dev>
References: <357246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357246#issuecomment-2486157921
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions😊
Took me a while to figure out that I need to put warpProgram in postFixup to hook GSettings schemas.
