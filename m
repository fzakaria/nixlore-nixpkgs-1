From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-lmstudio: init at 0.2.1
Date: Tue, 13 Jan 2026 21:50:02 +0000
Message-ID: <419464.c3746724473@nixpkgs.nixlore.dev>
In-Reply-To: <419464@nixpkgs.nixlore.dev>
References: <419464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419464#issuecomment-3746724473
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor `llm.tests` eval failure as this package does not expose `tests` attribute. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/479832
