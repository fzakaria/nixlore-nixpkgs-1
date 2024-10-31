From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Thu, 31 Oct 2024 14:05:58 +0000
Message-ID: <347160.c2449933585@nixpkgs.nixlore.dev>
In-Reply-To: <347160@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#issuecomment-2449933585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa, you can open another PR reverting the revert (or just re‐adding it) and redirecting the JDK to 23 if that works. Sorry for not being clearer in my original comment that this should have targeted `staging-next` to be able to use a JDK not pending removal.
