From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Sun, 24 Nov 2024 08:02:01 +0000
Message-ID: <349469.c2495861452@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2495861452
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted back to 1.48 because of breaking changes in playwright, the 1.49 changes are in https://github.com/NixOS/nixpkgs/pull/358638
