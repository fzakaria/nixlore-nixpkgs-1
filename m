From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Fri, 27 Jun 2025 23:55:15 +0000
Message-ID: <404663.c3014670876@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3014670876
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could reference this issue inside of `knownVulnerabilities` so that the issue is easier to find? But then you'd need both `allowInsecure` AND `allowUnfree`...
