From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add customPath support for non-standard PyPI directory structures
Date: Tue, 03 Sep 2024 15:14:33 +0000
Message-ID: <335990.c2326786998@nixpkgs.nixlore.dev>
In-Reply-To: <335990@nixpkgs.nixlore.dev>
References: <335990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335990#issuecomment-2326786998
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jason, thanks for your kind email. I'm afraid that I only did not respond because I'd have to learn a lot before making a judgement.

If you're blocking by this downloader, I suggest writing an expression that uses a more primitive fetcher: perhaps even `fetchurl` itself, which allows for you to control every aspect of how you download from a URL, and won't get tripped up on misinterpreting various attributes in corner cases.
