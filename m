From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Wed, 23 Oct 2024 19:30:19 +0000
Message-ID: <343618.c2433268152@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#issuecomment-2433268152
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @teto: I updated to 0.2.2 and simplified the code in hope of easing the review process.
Switching from `versionCheckHook` to `testers.testVersion` allowed to remove the temporarily wrapping of the binary.
Would you take a look again? :)
