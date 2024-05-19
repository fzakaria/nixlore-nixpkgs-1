From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.31 -> 0.1.38
Date: Sun, 19 May 2024 19:34:34 +0000
Message-ID: <312608.c2119337908@nixpkgs.nixlore.dev>
In-Reply-To: <312608@nixpkgs.nixlore.dev>
References: <312608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312608#issuecomment-2119337908
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current version of Ollama already in Nixpkgs it's broken already for me, doesn't do any VRAM allocation or anything. It worked before, but doesn't now for some reason. It's just like that for some reason seemingly though, it will work one moment then not the next. It at least builds though, not sure what would cause it to act that way since I don't think any recent changes have been made to the Ollama nix file
