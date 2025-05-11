From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 11 May 2025 09:58:21 +0000
Message-ID: <400369.c2869663955@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#issuecomment-2869663955
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit [3ae1d6b](https://github.com/NixOS/nixpkgs/commit/3ae1d6b28ab0833b17f1b06c4ed499a0e86da72a) applies the above compromise and updates the documentation accordingly. As seen in the screenshots hereunder, the generated HTML is slightly different, I would argue that the readability and clarity have improved.

I disagree. The part in the second screenshot, where we have "the following shell variables:" looks **really** odd. The list with those shell variables has less indent than the introduction to that list. That's not an improvement.
