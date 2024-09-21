From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Sat, 21 Sep 2024 19:33:49 +0000
Message-ID: <329917.c2365297921@nixpkgs.nixlore.dev>
In-Reply-To: <329917@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#issuecomment-2365297921
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation you chose might be hard to maintain, and risks drifting: upon update of the underlying package, one will need to be sure that the "candidates for extraction" (`archiveExtractList`) are still present and under the same name...
