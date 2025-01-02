From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytorch: just disable -Werror; fix darwin x64 build
Date: Thu, 02 Jan 2025 22:55:49 +0000
Message-ID: <367312.r2528378151@nixpkgs.nixlore.dev>
In-Reply-To: <367312@nixpkgs.nixlore.dev>
References: <367312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367312#pullrequestreview-2528378151
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Agreed, I can hardly see how `-Werror` is useful at deployment time. It would make more sense in a devShell`

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
