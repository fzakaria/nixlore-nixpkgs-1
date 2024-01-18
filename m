From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.11.53 -> 1.11.54
Date: Thu, 18 Jan 2024 18:29:22 +0000
Message-ID: <281458.c1899002617@nixpkgs.nixlore.dev>
In-Reply-To: <281458@nixpkgs.nixlore.dev>
References: <281458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281458#issuecomment-1899002617
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Element 1.11.54 works with neither https://github.com/matrix-org/dendrite/issues/3304 nor [Conduit](https://gitlab.com/famedly/conduit/-/issues/417), should this be reverted?

So let's say we reverted it. And then? I don't think the Element team will do anything about it.
Also "works with neither" seems to be not quite true. From the linked issue:

> It seems to be working correctly, but a pop-up with "<...>"

So it just shows a warning, but then continues to work fine.
