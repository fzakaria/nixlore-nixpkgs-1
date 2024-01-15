From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: raise ulimit on darwin
Date: Mon, 15 Jan 2024 23:10:19 +0000
Message-ID: <281232.c1892859006@nixpkgs.nixlore.dev>
In-Reply-To: <281232@nixpkgs.nixlore.dev>
References: <281232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281232#issuecomment-1892859006
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the python3Packages alias is still broken?

@ofborg build python311Packages.gradio python311Packages.gradio.passthru.tests python312Packages.gradio python312Packages.gradio.passthru.tests
