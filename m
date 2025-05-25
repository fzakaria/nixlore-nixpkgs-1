From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.492.3 -> 2.504.1
Date: Sun, 25 May 2025 08:51:13 +0000
Message-ID: <410352.c2907699692@nixpkgs.nixlore.dev>
In-Reply-To: <410352@nixpkgs.nixlore.dev>
References: <410352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410352#issuecomment-2907699692
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger: https://github.com/NixOS/nixpkgs/pull/410016 needs to be backported too, if we want this one to be backported. (The automated backport PR due to the "backport release-25.05" label will simply fail if we merge this to master before the other change.)
