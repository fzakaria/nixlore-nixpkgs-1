From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newelle: init at 0.9.7
Date: Fri, 06 Jun 2025 12:00:57 +0000
Message-ID: <409626.c2949034819@nixpkgs.nixlore.dev>
In-Reply-To: <409626@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626#issuecomment-2949034819
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the only module missing here is python binding of `gpt4all`?

And patch this function https://github.com/qwersyk/Newelle/blob/d097ed172cbb33e9eb996c6b347cd6b952416771/src/utility/pip.py#L51 out with `return None`
