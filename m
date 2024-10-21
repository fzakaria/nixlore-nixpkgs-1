From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lisp-modules: mass updates - including new quicklisp dist
Date: Mon, 21 Oct 2024 00:55:56 +0000
Message-ID: <349892.c2425345181@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892#issuecomment-2425345181
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this is related to this PR, but nixpkgs-review is now failing because of an infinite recursion in lisp-modules [Infinite recursion](https://github.com/user-attachments/assets/cfaf3c70-2dff-49fd-833f-005969febd72)

Getting the same `error: infinite recursion encountered` while running `nixpkgs-review`. 

Glad to know it's not just me. It was driving me nuts, almost reinstalled the whole system!

Thanks for checking, guys!
