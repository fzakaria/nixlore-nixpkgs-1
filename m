From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: enable darwin
Date: Tue, 26 Mar 2024 23:19:27 +0000
Message-ID: <299326.c2021626496@nixpkgs.nixlore.dev>
In-Reply-To: <299326@nixpkgs.nixlore.dev>
References: <299326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299326#issuecomment-2021626496
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I spent the evening building and testing `wails` on both NixOS and macOS, and checked that the dependent package, `snippetexpandergui` builds and runs with it too.

I tested the macOS build on an ancient iMac (x86_64-darwin). Do you fancy giving this PR a bash before I make it ready for review, especially if you're using an aarch64-darwin box?

I'm more than happy for you to take these changes and apply to your PR if you'd prefer.

Also happy for you to add yourself as a maintainer too.

Please note that since your PR was created, someone added the `mainProgram` meta entry already.
