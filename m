From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Fri, 29 Dec 2023 05:16:57 +0000
Message-ID: <272895.r1798588611@nixpkgs.nixlore.dev>
In-Reply-To: <272895@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#pullrequestreview-1798588611
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Since [upstream](https://github.com/freifunkMUC/wg-access-server/blob/0bfe69e43cdda5f6082792e1cb48cdb223bfaa78/Dockerfile#L28) is generating buildinfo, we should proably generate it  too.
- The executable seems to require other tools in PATH (like iptables). Maybe we should wrap the executable to make those tools available at runtime.
