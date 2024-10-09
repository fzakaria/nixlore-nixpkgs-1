From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 23:15:20 +0000
Message-ID: <347610.c2403602633@nixpkgs.nixlore.dev>
In-Reply-To: <347610@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#issuecomment-2403602633
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we move it to `ci/OWNERS` and add this to `.gitattributes` then syntax highlighting should work:

```
ci/OWNERS linguist-language=CODEOWNERS
```
