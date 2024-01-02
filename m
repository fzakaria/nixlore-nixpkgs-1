From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Tue, 02 Jan 2024 09:48:35 +0000
Message-ID: <269904.c1873804375@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1873804375
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the question… Emscripten has a writeable cache in this case. `git bisect` claims this update is the culprit, not any other change.
