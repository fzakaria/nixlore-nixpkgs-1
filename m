From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : No such file or directory (os error 2)
Date: Sun, 14 Apr 2024 07:40:32 +0000
Message-ID: <302431.c2053949046@nixpkgs.nixlore.dev>
In-Reply-To: <302431@nixpkgs.nixlore.dev>
References: <302431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302431#issuecomment-2053949046
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error happens when the program tries to launch the runtime, but `firefox` binary doesn't exist. Please also check if `~/.local/share/firefoxpwa/runtime/` exists and if it contains Firefox installation, and if file permissions are set correctly (at least read and execute).
