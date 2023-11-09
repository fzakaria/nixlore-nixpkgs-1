From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Thu, 09 Nov 2023 17:04:11 +0000
Message-ID: <266284.c1804216291@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284#issuecomment-1804216291
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, fair enough. I'll change it to use a custom type that does the same checks `types.path` does on the string, and self-describes as `string containing path`, or something along those lines, for nixos option search, so the type would show as `null or string containing path`.
