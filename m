From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Tue, 10 Dec 2024 15:03:04 +0000
Message-ID: <359145.c2531934641@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2531934641
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:
* `git fetch https://github.com/nartsisss/nixpkgs update-topiary`
* `git co FETCH_HEAD`
* got to a commit `deb0e6a0a8473105677ea6a038b114ebf56727a5`
* `nom build --system aarch64-darwin -f . topiary`
* `nom build --system x86_64-linux -f . topiary`

`aarch64-darwin` build was local, `x86_64-linux` one used a remote build server. I didn't wait for the topiary itself to finish building though.
