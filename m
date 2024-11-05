From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 18:12:21 +0000
Message-ID: <353880.c2457858949@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2457858949
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I just saw https://github.com/NixOS/nixpkgs/pull/319342. @h7x4 I guess the headless variants of these tools do not require Qt 4, then? We could simply drop the bundled Qt 4 and only ship the headless versions, I think, especially if that means we can keep the CLI tools.
