From: "rschulman" <rschulman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Thu, 03 Oct 2024 12:55:46 +0000
Message-ID: <289936.c2391353005@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2391353005
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a .direnv cache, but I've removed it, both by doing `nix-direnv-reload` and by simply deleting the `.direnv` directory, but neither seem to have solved the problem.
