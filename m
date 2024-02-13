From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 11:53:44 +0000
Message-ID: <288418.c1941339007@nixpkgs.nixlore.dev>
In-Reply-To: <288418@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#issuecomment-1941339007
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR with some comments from the forum - now there is `harden.enable` option that enables *everything* and each service can opt-out of some hardening features if these are needed by them.
