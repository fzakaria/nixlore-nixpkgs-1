From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 04 Dec 2023 23:58:23 +0000
Message-ID: <262789.c1839766638@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1839766638
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 could you please assist me with updating Flutter version in your `flutter-from-source` branch?

I have created Nix flake based on your work (see [here](https://github.com/maximoffua/flutter.nix)). But I cannot understand how to update Flutter version, specifically these hash sums of artifacts. Can you give me a hint of how to obtain a download URL and a proper hash for every component from `artifacts/hashes.nix` and files in `lockfiles/stable/`?
