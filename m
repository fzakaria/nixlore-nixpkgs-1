From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich-go: init at 0.13.2
Date: Wed, 17 Apr 2024 08:46:49 +0000
Message-ID: <303799.c2060730752@nixpkgs.nixlore.dev>
In-Reply-To: <303799@nixpkgs.nixlore.dev>
References: <303799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303799#issuecomment-2060730752
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry didn't answer the question in the description

`I have one Go-specific nixpkgs question`

I think what you did  is adequate, I don't think there is one rule that works for everything eg pdfcpu has that constraint.

You could specify rev, and use rev in `-X main.commit` , at this stage I would say it's up to maintainer eg yourself
