From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rwalk: init at 0.9.0
Date: Mon, 30 Dec 2024 23:06:53 +0000
Message-ID: <366586.c2565995510@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586#issuecomment-2565995510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream repo doesn't provide Cargo lock file. I think I should first make a pr there and then will make changes here?

Good point, I had not checked this.
So, switch back to vendoring the `Cargo.lock` in nixpkgs as you had done initially.
In the mean time, you could open an issue/PR upstream to ask them to track their `Cargo.lock`. No need to wait for them though.
