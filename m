From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: update version flag to match upstream
Date: Thu, 30 May 2024 14:29:15 +0000
Message-ID: <315725.c2139700979@nixpkgs.nixlore.dev>
In-Reply-To: <315725@nixpkgs.nixlore.dev>
References: <315725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315725#issuecomment-2139700979
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM.
> 
> It'd be great if you could add a `testers.testVersion` test to catch this going forward but while reviewing this, it appears that you can't run `--version` without a server running? That seems like an oversight.

@Atemu Yeah, agree -- didn't see an obvious way to return client version without a functioning Kubernetes API endpoint -- would be nice to be able to actually test for it in a meaningful way.
