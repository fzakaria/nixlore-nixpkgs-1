From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: disable lua on platforms where luajit is unavailable
Date: Thu, 28 Mar 2024 09:05:21 +0000
Message-ID: <299668.r1965538360@nixpkgs.nixlore.dev>
In-Reply-To: <299668@nixpkgs.nixlore.dev>
References: <299668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299668#pullrequestreview-1965538360
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, LGTM.

For the reference, Lua only appears to be used by the CLI but I was not able to make it work during a brief testing.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
