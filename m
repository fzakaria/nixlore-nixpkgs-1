From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.ollama.rocmOverrideGfx not working as expected
Date: Mon, 05 Aug 2024 14:28:26 +0000
Message-ID: <332446.c2269216032@nixpkgs.nixlore.dev>
In-Reply-To: <332446@nixpkgs.nixlore.dev>
References: <332446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332446#issuecomment-2269216032
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, it never occured to me that ollama will be running in the background the entire time and one does not have to start it manually. In this case, everything works and the env vars are applied :D
