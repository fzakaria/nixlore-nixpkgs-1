From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Sat, 15 Jun 2024 18:26:35 +0000
Message-ID: <320073.c2170472010@nixpkgs.nixlore.dev>
In-Reply-To: <320073@nixpkgs.nixlore.dev>
References: <320073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320073#issuecomment-2170472010
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, Github just truncated the file in the UI.
That's what you get from hosting projects on crappy, proprietary software .. 

Pointing out the exact error too from the get-go would have been helpful in any case.
Anyway - seems it broke with a recent rustc upgrade in nixpkgs.
This is already fixed with 11.14.1, as it updates the firefox base source. See #320114.
