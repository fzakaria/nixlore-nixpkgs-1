From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 03 Oct 2024 12:43:00 +0000
Message-ID: <345913.r2345457546@nixpkgs.nixlore.dev>
In-Reply-To: <345913@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#pullrequestreview-2345457546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Worth trying the following suggestions.

Note that `deferredModule` adds the option name to its `_file` location for error messages, and `"${options.foo}"` gives you a fully qualified option path, including `attrsOf` names such as the vhost name.
