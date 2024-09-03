From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 03 Sep 2024 10:43:40 +0000
Message-ID: <338795.c2326200903@nixpkgs.nixlore.dev>
In-Reply-To: <338795@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#issuecomment-2326200903
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems reasonable just wondering if the comment should be simplified and/or in the commit message instead.

Yeah, the comment is pretty long. But I felt using these global paths goes against the NixOS philosophy and is therefore controversial, so I wanted to explain everything with as much detail as possible. Feel free to tell me any concrete suggestions you may have on how to simplify it.

At first I had this text in the commit message but then I moved it into this comment because I didn't like how the code contained a patch without any explanation and users would have to search the Git history just to find an explanation why this patch exists and what it does.
