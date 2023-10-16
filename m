From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib, espeak-ng: fix darwin builds
Date: Mon, 16 Oct 2023 14:49:25 +0000
Message-ID: <261272.c1764651011@nixpkgs.nixlore.dev>
In-Reply-To: <261272@nixpkgs.nixlore.dev>
References: <261272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261272#issuecomment-1764651011
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Thanks for fixing mbrola. I have allowBroken set, which explains why it was working for me and not nixpkgs-review. I've updated head comment with a more useful review for x86_64-darwin.
