From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Thu, 29 Feb 2024 16:42:23 +0000
Message-ID: <289513.c1971534342@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#issuecomment-1971534342
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SomeoneSerge @philiptaron if any of you has time / availability to add a .pc file to llama-cpp ill be happy to try to propose using pkg-config to ollama . currently ollama is broken on nixpkgs because they want the lib files at specific places. Changing to pkg-config would fix that.

Agree, but I am a complete novice when it comes to `pkg-config`; the task is better suited for those who know how to use that means of ascent. I've got commit rights over in [ggerganov/llama.cpp](https://github.com/ggerganov/llama.cpp), so if you (or anyone here!) uncorks a patch, I'll see what I can do to get it merged.
