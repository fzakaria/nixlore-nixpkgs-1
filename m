From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Mon, 04 Nov 2024 20:07:09 +0000
Message-ID: <353554.c2455602730@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-2455602730
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I missed that. That change shouldn't be necessary; could you tell me what goes wrong if you remove that line?
I think the only change that the soju module needs is switching to a static user.
