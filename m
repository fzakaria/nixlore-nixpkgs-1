From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen-compose: 0.17.6 -> 0.18.0
Date: Mon, 04 Nov 2024 08:41:28 +0000
Message-ID: <351078.c2454107711@nixpkgs.nixlore.dev>
In-Reply-To: <351078@nixpkgs.nixlore.dev>
References: <351078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351078#issuecomment-2454107711
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update `mutagen` as well when you update `mutagen-compose`. It is not possible to use them together unless they have identical version numbers (see #349290, #353604)
