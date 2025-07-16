From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Wed, 16 Jul 2025 18:45:47 +0000
Message-ID: <423311.c3079872568@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3079872568
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thorough review and taking initiative to report and resolve the issue upstream, @dwt, 👏 

I could swear I had a `substituteInPlace` that would change `clear:True` to `clear:False`, not sure what why it wasn't working for me at the time.

Regardless applying an upstream patch until the next release is out is a much better solution.
