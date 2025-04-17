From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.mailhog: remove unsupported flags from sendmail & migrate to runTest
Date: Thu, 17 Apr 2025 12:44:12 +0000
Message-ID: <399113.c2812750909@nixpkgs.nixlore.dev>
In-Reply-To: <399113@nixpkgs.nixlore.dev>
References: <399113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399113#issuecomment-2812750909
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piotrkwiecinski That's an upstream bug. https://github.com/mailhog/mhsendmail/issues/37. I agree with patching it to fix the problem.
