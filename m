From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: skip flaky plugin test
Date: Mon, 06 Nov 2023 06:30:04 +0000
Message-ID: <265753.c1794165066@nixpkgs.nixlore.dev>
In-Reply-To: <265753@nixpkgs.nixlore.dev>
References: <265753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265753#issuecomment-1794165066
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@someplaceguy @robert-manchester Good points, thanks. Updated to unconditionally skip with checkFlags.
