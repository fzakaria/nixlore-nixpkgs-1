From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Thu, 28 Nov 2024 05:50:59 +0000
Message-ID: <359641.c2505311939@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2505311939
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it maybe make sense to keep `CGO_ENABLED` as part of the interface here like `GOFLAGS`, just because it’s so ubiquitous? (No strong opinion here, just wondering. Isn’t `GOFLAGS` also just an environment variable ultimately?)

Edit: Ah, I see you have plans for `GOFLAGS` too, okay :)
