From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Mon, 07 Apr 2025 10:33:27 +0000
Message-ID: <395804.c2782862443@nixpkgs.nixlore.dev>
In-Reply-To: <395804@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#issuecomment-2782862443
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have it packaged

Yup, you're right

>  Or is the issue that there is no hook / fetcher / .. for it?

But I think the issue is more about this, indeed. I also think it would probably be best if we just keep this as a simple update PR, especially since it's pretty much at the finish line. Let's look into using `yarn-berry` in a followup PR.
