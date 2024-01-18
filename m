From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] approxmc: init at 4.1.23
Date: Thu, 18 Jan 2024 00:21:47 +0000
Message-ID: <277278.c1897544474@nixpkgs.nixlore.dev>
In-Reply-To: <277278@nixpkgs.nixlore.dev>
References: <277278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277278#issuecomment-1897544474
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehh it should build on darwin but I don't feel like catching type missmatch without access to darwin machine. Changed platforms to `linux` on things that were not building
