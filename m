From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Request] (optional?) patch to disable grabbing file associations in Wine
Date: Tue, 24 Jun 2025 18:05:31 +0000
Message-ID: <417972.c3001422332@nixpkgs.nixlore.dev>
In-Reply-To: <417972@nixpkgs.nixlore.dev>
References: <417972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417972#issuecomment-3001422332
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm basically in favor. Although, it would be good to also bring this up with upstream. Maybe there is a rationale, we're missing?

If we do decide to implement it - and make it optional - , let's please make sure that toggling the option does not trigger a full rebuild. We've already got more than plenty distinct wine builds floating around ..
