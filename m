From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.glib: don't depend on elfutils
Date: Fri, 22 Mar 2024 21:59:31 +0000
Message-ID: <298177.r1955861726@nixpkgs.nixlore.dev>
In-Reply-To: <298177@nixpkgs.nixlore.dev>
References: <298177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298177#pullrequestreview-1955861726
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. There's a few other places where I made a similar check. https://github.com/NixOS/nixpkgs/pull/292250 is one. This is much better than those isLinux checks.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
