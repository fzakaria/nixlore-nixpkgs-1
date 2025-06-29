From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oku: init at 0.1.1
Date: Sun, 29 Jun 2025 12:32:28 +0000
Message-ID: <416833.c3016654173@nixpkgs.nixlore.dev>
In-Reply-To: <416833@nixpkgs.nixlore.dev>
References: <416833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416833#issuecomment-3016654173
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying a vendored version of `hicolor-icons` is not great, but I am not sure there is any alternative here. Maybe you could try copying the nixpkgs version, or even better just linking it and see if it still works ?
