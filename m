From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: passkey support missing
Date: Thu, 13 Nov 2025 16:08:44 +0000
Message-ID: <397347.c3528539812@nixpkgs.nixlore.dev>
In-Reply-To: <397347@nixpkgs.nixlore.dev>
References: <397347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397347#issuecomment-3528539812
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought I'd try again to see if anything changed but enabling `security.ipa` has been quite hard on my machine. I'm running unstable and it seems like there are some changes to krb5 and krb5Full that make it impossible to install without overrides.

I'm fixing this part in #461291 after getting stuck on the same thing.
