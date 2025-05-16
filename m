From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web-unwrapped}: {fix,modernize} update script
Date: Fri, 16 May 2025 23:42:24 +0000
Message-ID: <407741.c2887849680@nixpkgs.nixlore.dev>
In-Reply-To: <407741@nixpkgs.nixlore.dev>
References: <407741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407741#issuecomment-2887849680
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.
I would just revert line 15. It adds another dependency (gh) and one needs to login to it.
