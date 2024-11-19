From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.10 -> 6.12
Date: Tue, 19 Nov 2024 15:21:15 +0000
Message-ID: <356972.c2486013805@nixpkgs.nixlore.dev>
In-Reply-To: <356972@nixpkgs.nixlore.dev>
References: <356972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356972#issuecomment-2486013805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a lot of test builds. Only breakage I found was strace, which should have been fixed by #357084.
