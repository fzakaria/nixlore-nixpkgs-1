From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 13:40:13 +0000
Message-ID: <357523.c2531667944@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2531667944
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi , @JohnRTitor can you review this PR ?
For me all is good but if you see anyone is missing ?

One question from @GaetanLepage is that : 

What is the best : 
`writeShellScript` + `{lib.getExe foo}`
`writeShellApplication` + `runtimeInputs`

Best Regards
