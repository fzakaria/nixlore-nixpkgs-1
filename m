From: "JamesGallicchio" <JamesGallicchio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Sun, 26 Apr 2026 20:15:02 +0000
Message-ID: <391108.c4322907360@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-4322907360
X-GitHub-Login: JamesGallicchio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henningphan Could you elaborate on why `LoadCredential` was not sufficient for your use case? FRP supports reading the token from a file, but maybe this is a new feature.
