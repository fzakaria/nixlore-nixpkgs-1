From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: remove enum-compat
Date: Thu, 24 Oct 2024 17:28:59 +0000
Message-ID: <350778.c2435914009@nixpkgs.nixlore.dev>
In-Reply-To: <350778@nixpkgs.nixlore.dev>
References: <350778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350778#issuecomment-2435914009
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this blocked by https://github.com/NixOS/nixpkgs/pull/349608?

Borgy was failing due to fs not being able to find enum34, but it looks like it fixed itself.
