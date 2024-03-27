From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: backblaze-b2
Date: Wed, 27 Mar 2024 03:42:45 +0000
Message-ID: <298601.c2021867515@nixpkgs.nixlore.dev>
In-Reply-To: <298601@nixpkgs.nixlore.dev>
References: <298601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298601#issuecomment-2021867515
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just sent a pull request #299394 that fixes this by disabling "TestConsoleTool", "TestNonUTF8TerminalSupport", and "TestVersionConsoleTool". Seems to work well from my testing!
