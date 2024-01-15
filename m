From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio-client: allow local networking on darwin
Date: Mon, 15 Jan 2024 23:18:09 +0000
Message-ID: <281234.c1892863507@nixpkgs.nixlore.dev>
In-Reply-To: <281234@nixpkgs.nixlore.dev>
References: <281234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281234#issuecomment-1892863507
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the python3Packages alias is still broken on ofborg?

@ofborg build python311Packages.gradio-client python311Packages.gradio-client.passthru.tests python312Packages.gradio-client python312Packages.gradio-client.passthru.tests
