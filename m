From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: init at version 0.12
Date: Fri, 24 Nov 2023 18:52:57 +0000
Message-ID: <264835.c1825997421@nixpkgs.nixlore.dev>
In-Reply-To: <264835@nixpkgs.nixlore.dev>
References: <264835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264835#issuecomment-1825997421
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @aldoborrero I tried to add your repository as a flakes input. do you have an example how to do this correctly with a nixpkgs.overlay and using llm.withplugins? i want to try to add llm-lmc

I manually added llm-mlc to my config but probably these commands don't work yet:
```
llm mlc pip install --pre --force-reinstall \
  mlc-ai-nightly \
  mlc-chat-nightly \
  -f https://mlc.ai/wheels
llm mlc setup
```
we might need to package mlc-ai and mlc-chat manually and add them to propagatedBuildInputs to llm-mlc
