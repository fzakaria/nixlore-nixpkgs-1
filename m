From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens Lens Error EACCES permission denied
Date: Sat, 21 Oct 2023 21:14:35 +0000
Message-ID: <261358.c1773923066@nixpkgs.nixlore.dev>
In-Reply-To: <261358@nixpkgs.nixlore.dev>
References: <261358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261358#issuecomment-1773923066
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran into this issue before, not relating to nixpkgs I think, the solution was to delete the extensions directory. I think this is a bug with Lens itself and not our packaging.
