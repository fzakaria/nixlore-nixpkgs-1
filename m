From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Tue, 02 Jul 2024 14:17:09 +0000
Message-ID: <291282.c2203347138@nixpkgs.nixlore.dev>
In-Reply-To: <291282@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#issuecomment-2203347138
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like the issue with base branch (`staging`) breaking due to eval failures. Could not be reproduced on a `aarch64-darwin` builder on my end.
