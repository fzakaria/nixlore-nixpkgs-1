From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: mark as insecure
Date: Mon, 28 Apr 2025 11:47:53 +0000
Message-ID: <402511.c2834985644@nixpkgs.nixlore.dev>
In-Reply-To: <402511@nixpkgs.nixlore.dev>
References: <402511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402511#issuecomment-2834985644
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The component involved in this security issue does not appear to be effective on Linux. However, to be honest, I’m not entirely sure, as I don’t use this package myself. I submitted this PR because of the lack of an active maintainer.

As the author has confirmed that the issue will be addressed in the next release, we only need to backport the fix to release-24.11 during the next upgrade.
