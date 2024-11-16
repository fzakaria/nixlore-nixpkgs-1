From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Sat, 16 Nov 2024 13:19:21 +0000
Message-ID: <344289.c2480558332@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2480558332
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the `badPlatforms` addition. Indeed, someone told me that the `x86_64-darwin` failure will automatically start to work once the sdk update will land in `master`.
