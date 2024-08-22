From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Thu, 22 Aug 2024 22:34:06 +0000
Message-ID: <335969.r2255910487@nixpkgs.nixlore.dev>
In-Reply-To: <335969@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#pullrequestreview-2255910487
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Personally I'd stick with the "all the runtimes" in roslyn-ls if it has hard-coded requirements for it, rather than adding our own msbuild property overrides. But 1) I don't use roslyn-ls, 2) my opinion is weakly held, and 3) I value consistency with upstream quite highly to reduce work.

Reviewed-by: Smaug123 <Smaug123@users.noreply.github.com>
