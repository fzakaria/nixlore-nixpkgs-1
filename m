From: "moinessim" <moinessim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 25 Jan 2024 00:07:53 +0000
Message-ID: <283430.c1909128799@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-1909128799
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dotnet is publishing to the runtime target folder because we are passing the rid since [this](https://github.com/NixOS/nixpkgs/commit/c51141d9972c54a93b4088b95720855754b6a07e) commit.
