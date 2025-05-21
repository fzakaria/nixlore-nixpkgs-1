From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web-unwrapped}: {fix,modernize} update script
Date: Wed, 21 May 2025 11:14:54 +0000
Message-ID: <407741.c2897562523@nixpkgs.nixlore.dev>
In-Reply-To: <407741@nixpkgs.nixlore.dev>
References: <407741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407741#issuecomment-2897562523
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It replaces `wget` with `gh`, which is arguably more correct in following its API than writing a curl request manually.

Almost all update scripts in nixpkgs don't use `gh`, so I think it's better to aim for consistency.
