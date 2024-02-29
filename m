From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Thu, 29 Feb 2024 11:27:51 +0000
Message-ID: <289513.c1970934015@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#issuecomment-1970934015
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @philiptaron if any of you has time / availability to add a .pc file to llama-cpp ill be happy to try to propose using pkg-config to ollama . currently ollama is broken on nixpkgs because they want the lib files at specific places. Changing to pkg-config would fix that.
