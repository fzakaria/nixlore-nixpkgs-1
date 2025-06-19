From: "Gastove" <Gastove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 19 Jun 2025 16:08:25 +0000
Message-ID: <283430.c2988602910@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988602910
X-GitHub-Login: Gastove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin ah, apologies -- @moinessim is precisely correct, I do have a DLL, but it' s library code, so no executable. I was just quipping because seeing `bin/` in the path always makes me think it's looking for an executable.
