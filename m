From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: default enableEGL to true
Date: Mon, 22 Jul 2024 21:20:27 +0000
Message-ID: <328907.c2243834460@nixpkgs.nixlore.dev>
In-Reply-To: <328907@nixpkgs.nixlore.dev>
References: <328907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328907#issuecomment-2243834460
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed mangoapp, and by extension gamescope-session/Jovian. `glewInit()` simply fails.
